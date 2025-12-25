From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boxfort: 0.1.4 -> 0.1.5; criterion: 2.4.2 -> 2.4.3
Date: Thu, 25 Dec 2025 17:09:39 +0000
Message-ID: <455711.c3691610583@nixpkgs.nixlore.dev>
In-Reply-To: <455711@nixpkgs.nixlore.dev>
References: <455711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455711#issuecomment-3691610583
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455711 --additional-package criterion.passthru.tests.version`
Commit: `c56e245600292b5a630cf19bcee0ca9418c3f94d`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- boxfort
- boxfort.dev
- criterion
- criterion.dev
- criterion.passthru.tests.version
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- siril

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openroad

  :white_check_mark: 12 packages built:

- boxfort
- boxfort.dev
- criterion
- criterion.dev
- criterion.passthru.tests.version
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- siril

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-scip
- scipopt-ug

  :white_check_mark: 5 packages built:

- boxfort
- boxfort.dev
- criterion
- criterion.dev
- criterion.passthru.tests.version

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-scip
- scipopt-ug

  :white_check_mark: 5 packages built:

- boxfort
- boxfort.dev
- criterion
- criterion.dev
- criterion.passthru.tests.version

---

Error logs: `aarch64-linux`

openroad
<pre>IntegrationTest tcl stt log_compare            =   4.56 sec*proc (7 tests)
IntegrationTest tcl tap log_compare            =   9.56 sec*proc (25 tests)
IntegrationTest tcl upf log_compare            =   3.71 sec*proc (3 tests)
IntegrationTest tcl utl log_compare            =   1.73 sec*proc (6 tests)
IntegrationTest tcl utl passfail               =   0.32 sec*proc (1 test)

Total Test time (real) = 2735.77 sec

The following tests FAILED:
        542 - dpo.multi_height1.tcl (Failed)                    IntegrationTest tcl dpo log_compare
        730 - cts.balance_levels.tcl (Failed)                   IntegrationTest tcl cts log_compare
        731 - cts.balance_levels.py (Failed)                    IntegrationTest python cts log_compare
        747 - cts.lvt_lib.tcl (Failed)                          IntegrationTest tcl cts log_compare
        921 - psm.gcd_all_vss.tcl (Failed)                      IntegrationTest tcl psm log_compare
        922 - psm.gcd_em_test_vdd.tcl (Failed)                  IntegrationTest tcl psm log_compare
        923 - psm.gcd_em_test_vdd.py (Failed)                   IntegrationTest python psm log_compare
        936 - psm.insert_decap1.tcl (Failed)                    IntegrationTest tcl psm log_compare
        938 - psm.insert_decap_with_padding1.tcl (Failed)       IntegrationTest tcl psm log_compare
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
