From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Wed, 14 Jan 2026 08:17:51 +0000
Message-ID: <477789.c3748355961@nixpkgs.nixlore.dev>
In-Reply-To: <477789@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#issuecomment-3748355961
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477789`
Commit: [`525c4d92dc12fcc0de289927a4a05c4fd0055e7a`](https://github.com/NixOS/nixpkgs/commit/525c4d92dc12fcc0de289927a4a05c4fd0055e7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/525c4d92dc12fcc0de289927a4a05c4fd0055e7a..pull/477789/head))
Merge: [`f8bb80dd2df96f18f2212b16b2d92b523c9308db`](https://github.com/NixOS/nixpkgs/commit/f8bb80dd2df96f18f2212b16b2d92b523c9308db)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/20985655004

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openroad

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openroad

---

Error logs: `aarch64-linux`

openroad
<pre>IntegrationTest tcl rcx passfail               =   0.23 sec*proc (1 test)
IntegrationTest tcl rmp log_compare            = 129.83 sec*proc (19 tests)
IntegrationTest tcl rsz log_compare            = 367.48 sec*proc (185 tests)
IntegrationTest tcl rsz passfail               =   0.43 sec*proc (1 test)
IntegrationTest tcl stt log_compare            =   3.13 sec*proc (7 tests)
IntegrationTest tcl tap log_compare            =   8.50 sec*proc (33 tests)
IntegrationTest tcl upf log_compare            =   3.04 sec*proc (4 tests)
IntegrationTest tcl utl log_compare            =   1.28 sec*proc (6 tests)
IntegrationTest tcl utl passfail               =   0.27 sec*proc (1 test)

Total Test time (real) = 566.94 sec

The following tests FAILED:
	1129 - psm.gcd_all_vss.tcl (Failed)                      IntegrationTest tcl psm log_compare
	1130 - psm.gcd_em_test_vdd.tcl (Failed)                  IntegrationTest tcl psm log_compare
	1131 - psm.gcd_em_test_vdd.py (Failed)                   IntegrationTest python psm log_compare
	1144 - psm.insert_decap1.tcl (Failed)                    IntegrationTest tcl psm log_compare
	1146 - psm.insert_decap_with_padding1.tcl (Failed)       IntegrationTest tcl psm log_compare
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openroad
