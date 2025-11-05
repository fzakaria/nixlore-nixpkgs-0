From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 05 Nov 2025 19:00:29 +0000
Message-ID: <458786.c3492852025@nixpkgs.nixlore.dev>
In-Reply-To: <458786@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#issuecomment-3492852025
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458786`
Commit: `48e089295a43ef2f0d83321873ed1e1c4d1554a6`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- abseil-cpp_202505
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openroad

  :white_check_mark: 4 packages built:

- abseil-cpp_202505
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

  :white_check_mark: 1 package built:

- abseil-cpp_202505

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

  :white_check_mark: 1 package built:

- abseil-cpp_202505

---

Error logs: `aarch64-linux`

openroad
<pre>IntegrationTest tcl stt log_compare            =   4.50 sec*proc (7 tests)
IntegrationTest tcl tap log_compare            =   9.47 sec*proc (25 tests)
IntegrationTest tcl upf log_compare            =   3.71 sec*proc (3 tests)
IntegrationTest tcl utl log_compare            =   1.73 sec*proc (6 tests)
IntegrationTest tcl utl passfail               =   0.32 sec*proc (1 test)

Total Test time (real) = 2785.98 sec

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
