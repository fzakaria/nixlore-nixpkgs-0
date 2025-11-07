From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] highs: 1.10.0 -> 1.12.0, add galabovaa as maintainer
Date: Fri, 07 Nov 2025 21:43:39 +0000
Message-ID: <456190.c3505099916@nixpkgs.nixlore.dev>
In-Reply-To: <456190@nixpkgs.nixlore.dev>
References: <456190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456190#issuecomment-3505099916
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `or-tools`:
```
[  FAILED  ] 1 test, listed below:
[  FAILED  ] HighsMessageCallbackTest/MessageCallbackTest.ObjectiveValueAndEndingSubstring/1, where GetParam() = { solver_type: highs, support_message_callback: 1, support_interrupter: 0, integer_variables: 1, ending_substring: "(heuristics)", solve_parameters: gscip { } gurobi { } glop { } cp_sat { } pdlp { } glpk { } highs { } }

 1 FAILED TEST

...
99% tests passed, 1 tests failed out of 603

Total Test time (real) = 159.42 sec

The following tests FAILED:
        129 - cxx_math_opt_solvers_highs_solver_test (Failed)
Errors while running CTest
```

cc @flokl
