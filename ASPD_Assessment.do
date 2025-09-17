* ASPD Assessment 2025
* Date created: 16 May 2025
* Date submitted: 30 May 2025
* Allocated Cancer: Oesophagus

* Housekeeping
cd "/Users/thomaspetroff/Desktop/Term 3/Analysing Survey and Population Data/Assessment/Stata" // cd code condensed for anonymity purposes. 
clear all
capture log close
set more off
cap log close
log using ASPD_Assessment, replace

******************************** PART 1 ********************************


/* 1. Show the age distribution of each cancer, and write a commentary on the distributions (8%) */

/* 2. Present an analysis of survival since diagnosis for each cancer for the first four years since diagnosis and write a short commentary on your findings (10%) */

/* 3. Present an analysis of mortality rates for each cancer in each single year following diagnosis for the first four years since diagnosis. Write a short commentary on these results. (11%) */

* COLON CANCER

* 1.1 

	use ASPD2025_Colon_Cancer
	describe 
		// each observation corresponds to a person
		// 111,140 observations
		// 10 variables

	codebook agegrp_diag // no missing values for agegrp_diag
	tab agegrp_diag
	

	* Plot the age distribution of colon cancer
	hist agegrp_diag, discrete percent title("Age distribution of colon cancer") xlabel(10 20 30 40 50 60 70 80, valuelabel)
	
	* save plot
	graph save colon_cancer_dist.gph, replace	

* 1.2

	* See how dead is coded
	codebook dead // alive or censored 0, dead 1
	
	/* create a variable called timeout that represents when the individual has a failure. In other words, create a variable to represent when an individual dies or leaves the study. */
	gen timeout = dateexit
	
	* Now, prepare data for survival analysis
	stset timeout, id(id) failure(dead==1) origin(time datediag) enter(time datediag) scale(365.25) // no exclusions, all _st values == 1
	
	* Split the data for censoring purposes
	stsplit year, at(0(1)4)
	
	* label the year variable
	label var year "single years following diagnosis"
	
	* limit analysis to only the first four years since diagnosis
	drop if year == 4
	
	* Survival function with SEs and 95% CIs 
	sts list, at(1 2 3 4)
	
	* Graph results
	sts graph, title("Colon cancer survival (Kaplan-Meier)") xtitle("Years after diagnosis")

* 1.3 
	
	* obtain mortality rates per year following the first four years since diagnosis
	strate year, per(1000) 
	


* OESOPHAGUS CANCER

* 1.1

	use ASPD2025_Oesophagus_Cancer

	describe 
		// 39,800 observations
		// 10 variables

	codebook agegrp_diag // no missing values for agegrp_diag
	tab agegrp_diag
	display 33.39+32.65
	
	* Plot the age distribution of oesophagus cancer
	hist agegrp_diag, discrete percent title("Age distribution of oesophagus cancer") xlabel(10 20 30 40 50 60 70 80, valuelabel)
	
	* Save plot
	graph save oesophagus_cancer_dist.gph, replace
	
* 1.2 
	
	gen timeout = dateexit
	
	* Now, prepare data for survival analysis
	stset timeout, id(id) failure(dead==1) origin(time datediag) enter(time datediag) scale(365.25) // no exclusions, all _st values == 1
	
	* Split the data for censoring purposes
	stsplit year, at(0(1)4)
	
	* label the year variable
	label var year "single years following diagnosis"
	
	* limit analysis to only the first four years since diagnosis
	drop if year == 4
	
	* Survival function with SEs and 95% CIs 
	sts list, at(1 2 3 4)
	
	* Graph results
	sts graph, title("Oesophagus cancer survival (Kaplan-Meier)") xtitle("Years after diagnosis")

* 1.3 

	* obtain mortality rates per year following the first four years since diagnosis
	strate year, per(1000) 
	
	// save file for reference later, this is our allocated cancer
	save ASPD2025_Oesophagus_Cancer_Edits, replace
	

* SKIN CANCER

* 1.1

	use ASPD2025_Skin_Cancer

	describe 
		// 14,870 observations
		// 10 variables

	codebook agegrp_diag // no missing values for agegrp_diag
	tab agegrp_diag
	
	* Plot the age distribution of skin cancer
	hist agegrp_diag, discrete percent title("Age distribution of skin cancer") xlabel(10 20 30 40 50 60 70 80, valuelabel)
	
	* save plot
	graph save skin_cancer_dist.gph, replace
	
* 1.2

	gen timeout = dateexit
	
	* Now, prepare data for survival analysis
	stset timeout, id(id) failure(dead==1) origin(time datediag) enter(time datediag) scale(365.25) // no exclusions, all _st values == 1
	
	* Split the data for censoring purposes
	stsplit year, at(0(1)4)
	
	* label the year variable
	label var year "single years following diagnosis"
	
	* limit analysis to only the first four years since diagnosis
	drop if year == 4
	
	* Survival function with SEs and 95% CIs 
	sts list, at(1 2 3 4)
	
	* Graph results
	sts graph, title("Skin cancer survival (Kaplan-Meier)") xtitle("Years after diagnosis")
	
* 1.3

	* obtain mortality rates per year following the first four years since diagnosis
	strate year, per(1000) 
	

* STOMACH CANCER

* 1.1

	use ASPD2025_Stomach_Cancer

	describe 
		// 118,647 observations
		// 10 variables

	codebook agegrp_diag // no missing values for agegrp_diag
	tab agegrp_diag 
	
	* Plot the age distribution of stomach cancer
	hist agegrp_diag, discrete percent title("Age distribution of stomach cancer") xlabel(10 20 30 40 50 60 70 80, valuelabel)
	
	* save plot
	graph save stomach_cancer_dist.gph, replace
	
* 1.2

	gen timeout = dateexit
	
	* Now, prepare data for survival analysis
	stset timeout, id(id) failure(dead==1) origin(time datediag) enter(time datediag) scale(365.25) // no exclusions, all _st values == 1
	
	* Split the data for censoring purposes
	stsplit year, at(0(1)4)
	
	* label the year variable
	label var year "single years following diagnosis"
	
	* limit analysis to only the first four years since diagnosis
	drop if year == 4
	
	* Survival function with SEs and 95% CIs 
	sts list, at(1 2 3 4)
	
	* Graph results
	sts graph, title("Stomach cancer survival (Kaplan-Meier)") xtitle("Years after diagnosis")
	
* 1.3

	* obtain mortality rates per year following the first four years since diagnosis
	strate year, per(1000) 


* TESTICULAR CANCER

* 1.1

	use ASPD2025_Testicular_Cancer
	
	describe 
		// 16,337 observations
		// 10 variables

	codebook agegrp_diag // no missing values for agegrp_diag
	tab agegrp_diag
		
	* Plot the age distribution of testicular cancer
	hist agegrp_diag, discrete percent title("Age distribution of testicular cancer") xlabel(10 20 30 40 50 60 70 80, valuelabel)
	
	* save plot
	graph save testicular_cancer_dist.gph, replace
	
* 1.2

	gen timeout = dateexit
	
	* Now, prepare data for survival analysis
	stset timeout, id(id) failure(dead==1) origin(time datediag) enter(time datediag) scale(365.25) // no exclusions, all _st values == 1
	
	* Split the data for censoring purposes
	stsplit year, at(0(1)4)
	
	* label the year variable
	label var year "single years following diagnosis"
	
	* limit analysis to only the first four years since diagnosis
	drop if year == 4
	
	* Survival function with SEs and 95% CIs 
	sts list, at(1 2 3 4)
	
	* Graph results
	sts graph, title("Testicular cancer survival (Kaplan-Meier)") xtitle("Years after diagnosis")
	
* 1.3

	* obtain mortality rates per year following the first four years since diagnosis
	strate year, per(1000) 


******************************** PART 2 ********************************

* OESOPHAGUS CANCER ONLY
use ASPD2025_Oesophagus_Cancer_Edits

/* 4. Make a variable for decade of diagnosis by grouping period of diagnosis into two decades. Present the distribution of people diagnosed in each region by decade in a table or figure, and write one or two sentences summarising the results. (4%) */

	// Make a variable for decade of diagnosis
	gen decadediag = perdiag
	recode decadediag 1/2 = 0 3/4 = 1
	label define decadediag 0 "1971-1980" 1 "1981-1990"
	label val decadediag decadediag
	label var decadediag "decade of diagnosis"

	codebook north // only 2 regions (Elsewhere 0, Northern 1)

	save ASPD2025_Oesophagus_Cancer_Edits, replace
	
	// table of results
	tab decadediag north 
	// in both periods, it looks like the elsewhere region has more diagnoses. 

	// Make a plot and avoid scientific notation
	graph bar (count), over(north) by(decadediag, title("Distribution of oesophagus cancer in each region by decade"))

/* 5. Investigate whether region where the individual was diagnosed is associated with mortality, before and after adjusting for any confounders. Write a paragraph summarising your approach, present the key results in a table and write a few sentences summarising the crude and adjusted results from this analysis. (20%) */

* stset the data
stset timeout, id(id) failure(dead==1) origin(time datediag) enter(time datediag) scale(365.25)

* only interested in the first year since diagnosis
stsplit year_1, at(0 1)
drop if year_1 == 1

* Note to self:

* sts test: compares survival functions
* stmh: compares mortality rates
	
* Crude analysis - before adjusting for confounders
	
	* just gives us a test of association, doesn't give any measure of effect
	sts test north
	/* We have strong evidence to suggest that survival of oesophagus cancer differs by region. */
	
	* other tests of association with mortality
	sts test agegrp_diag // associated with mortality
	sts test perdiag // associated with mortality
	sts test decadediag // associated with mortality
	
	* tests of association with region
	mhodds north agegrp_diag // strong evidence against the H0
	mhodds north perdiag // weak evidence against the H0
	
	// obtain mortality rates by region
	strate north, per(1000)
	
	// The mortality rate ratio comparing the northern region to elsewhere is 1.133
	stmh north, compare(1,0)
	
	* graph results
	sts graph, by(north) title("Oesophagus survival by region (Kaplan-Meier)") xtitle("1 year") legend(order(1 "Northern" 2 "Elsewhere"))
	
	sts graph, by(agegrp_diag)
	mhodds north agegrp_diag

* Adjusting for potential confounders

		* age group is likely a confounder
		stmh north, compare(1,0) by(agegrp_diag) 
		// adjusting for age, the MRR comparing the northern region to the souther region is 1.1
		
		* Period of diagnosis
		stmh north, compare(1,0) by(perdiag) // weak evidence against the H0 of EM
		codebook perdiag
		/* adjusting for period of diagnosis, the MRR comparing the northern region to the southern region is 1.127 */

/* 6. Investigate whether there is any evidence that the association between region where the individual was diagnosed and mortality differs by decade of diagnosis (i.e. effect modification by decade of diagnosis). Report your findings, including a table of the results and several sentences summarising the key findings. (15%) */

	codebook decadediag // 0 1971-1980, 1 1981-1990
	
	* We'll use MH here because we want rate ratios and whether effect modification occurs.
	stmh north if decadediag == 0, compare(1,0) // 1971-1980
	stmh north if decadediag == 1, compare(1,0) // 1981-1990
	stmh north, compare(1,0) by(decadediag) // weak evidence to go against the H0.

/* 7. Investigate how decade of diagnosis is associated with mortality, report your findings and write a few sentences describing what is adds to your findings in part 6. (8%) */

	sts test decadediag
	stmh decadediag, compare(0,1) 
	codebook decadediag
	
	sts graph, by(decadediag) title("Oesophagus survival by decade (Kaplan-Meier)") xtitle("1 year") legend(order(1 "1971-1980" 2 "1981-1990"))
	
	* save
	save ASPD2025_Oesophagus_Cancer_Part2, replace
	
******************************** PART 3 ********************************
* use ASPD2025_Oesophagus_Cancer_Edits

/* For OESOPHAGUS CANCER ONLY looking at the FIRST FOUR YEARS since diagnosis
in the SOUTHERN REGION: */

use ASPD2025_Oesophagus_Cancer_Edits, replace

* only interested in the southern region
codebook north
drop if north == 1

* stset the data 
stset timeout, id(id) failure(dead==1) origin(time datediag) enter(time datediag) scale(365.25)

/* 8. Use a piecewise exponential regression model to investigate the effects of time since diagnosis on mortality, reporting and commenting on the hazard ratios obtained. (4%) */

streg i.year, d(e) // modeled hazard can vary by year of diagnosis
// year 0 is not displayed, HR is 1.00

	// hazard 2 years since diagnosis
	display .3973607 *  1.902514 // .75598429
	
	// hazard 3 years since diagnosis
	display .2068476  *  1.902514 // .39353045
	
	// hazard 4 years since diagnosis
	display .1235416   *  1.902514 // .23503962
	
	// check that these hazards match what we obtain with strate
	strate year decadediag
	
	// store estimates
	estimates store model8
	lrtest model8 model9 // p-value < 0.0001, strong evidence against the H0
	
streg i.decadediag, d(e)
	
tab year

/* 9. Extend this model to investigate the effects of decade of diagnosis, interpret your results, and state whether a model including decade of diagnosis is a better fit to the data than a model without decade of diagnosis. (4%) */

streg i.year i.decadediag, d(e)
estimates store model9 // store estimates for later

/* 10. Investigate if there is evidence of effect modification between time since diagnosis components and the decade of diagnosis. Interpret your results, stating whether this model is a better fit to the data than the model without effect modification. (8%) */

streg i.year##i.decadediag, d(e)
estimates store model10
lrtest model9 model10 // p-value < 0.0001, suggests that the model with interaction is a better fit

**************************** END OF DO-FILE ****************************************








