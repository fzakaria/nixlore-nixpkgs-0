From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] highs: 1.14.0 -> 1.16.0
Date: Fri, 20 Nov 2026 21:26:59 +0000
Message-ID: <588814.c7051024098@nixpkgs.nixlore.dev>
In-Reply-To: <588814@nixpkgs.nixlore.dev>
References: <588814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588814#issuecomment-7051024098
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588814`
Commit: `882815c710fd18b4faa6dad5062ed0fe69990986`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- or-tools
- openroad
- python314Packages.ortools
- python314Packages.slothy
- slothy
- librelane

  ✅ 52 packages built:

- highs
- haskellPackages.highs-lp
- python313Packages.highspy
- python313Packages.sleqp
- python313Packages.ortools
- python313Packages.slothy
- pinocchio
- python314Packages.casadi
- haskellPackages.casadi-bindings-internal
- casadi
- python313Packages.cvxpy
- ndcurves
- python314Packages.highspy
- python313Packages.casadi
- python313Packages.ndcurves
- python314Packages.ndcurves
- python313Packages.qutip
- python313Packages.pepit
- python313Packages.pinocchio
- python314Packages.pinocchio
- aligator
- python313Packages.example-robot-data
- python314Packages.sleqp
- python314Packages.cvxpy
- sleqp
- python313Packages.tsid
- python314Packages.tsid
- tsid
- toppra
- python314Packages.pepit
- python313Packages.qpsolvers
- python314Packages.qutip
- python314Packages.neuralfoil
- crocoddyl
- mim-solvers
- python314Packages.qpsolvers
- python314Packages.crocoddyl
- python314Packages.aerosandbox
- python314Packages.example-robot-data
- python313Packages.neuralfoil
- python314Packages.mim-solvers
- python313Packages.jaxopt
- python313Packages.mim-solvers
- python313Packages.aerosandbox
- python313Packages.aligator
- python314Packages.aligator
- python314Packages.jaxopt
- python313Packages.crocoddyl
- python314Packages.brax
- python313Packages.brax
- python313Packages.evosax
- python314Packages.evosax

---

or-tools
<pre>Total Test time (real) = 136.11 sec

The following tests did not run:
	 15 - cxx_algorithms_radix_sort_test (Disabled)
	 19 - cxx_graph_bidirectional_dijkstra_test (Disabled)
	 32 - cxx_graph_min_cost_flow_test (Disabled)
	 43 - cxx_sat_2d_rectangle_presolve_test (Disabled)
	 57 - cxx_sat_cp_model_presolve_random_test (Disabled)
	 58 - cxx_sat_cp_model_presolve_test (Disabled)
	 59 - cxx_sat_cp_model_search_test (Disabled)
	 82 - cxx_sat_integer_expr_test (Disabled)
	157 - cxx_math_opt_cpp_model_test (Disabled)
	166 - cxx_math_opt_cpp_variable_and_expressions_test (Disabled)
	189 - cxx_math_opt_solvers_gscip_solver_test (Disabled)
	191 - cxx_math_opt_solvers_cp_sat_solver_test (Disabled)
	195 - cxx_math_opt_solvers_highs_solver_test (Disabled)

The following tests FAILED:
	553 - bzl_cc_example_cgc_test_solution (Failed)
Errors while running CTest</pre>
