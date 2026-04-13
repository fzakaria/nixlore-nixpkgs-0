From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 26Q1 -> 26Q2
Date: Mon, 13 Apr 2026 14:57:31 +0000
Message-ID: <509411.c4237365007@nixpkgs.nixlore.dev>
In-Reply-To: <509411@nixpkgs.nixlore.dev>
References: <509411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509411#issuecomment-4237365007
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509411`
Commit: [`10ba57b3a28a24893fc488eabc2dd25d1b29b618`](https://github.com/NixOS/nixpkgs/commit/10ba57b3a28a24893fc488eabc2dd25d1b29b618) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10ba57b3a28a24893fc488eabc2dd25d1b29b618..pull/509411/head))
Merge: [`29d2396ebfd063af1f6eede6ec3cc975bbba1549`](https://github.com/NixOS/nixpkgs/commit/29d2396ebfd063af1f6eede6ec3cc975bbba1549)

Logs: https://github.com/gonsolo/nixpkgs-review-gha/actions/runs/24318584546

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- librelane
- librelane.dist
- openroad

---

Error logs: `x86_64-linux`

openroad
<pre>module_dcalc                                   = 178.43 sec*proc (383 tests)
module_graph                                   =  23.41 sec*proc (110 tests)
module_liberty                                 = 236.27 sec*proc (1065 tests)
module_network                                 =  18.72 sec*proc (604 tests)
module_parasitics                              =  90.92 sec*proc (216 tests)
module_power                                   =  74.27 sec*proc (93 tests)
module_sdc                                     =  59.96 sec*proc (909 tests)
module_sdf                                     =  67.46 sec*proc (125 tests)
module_search                                  = 261.27 sec*proc (1881 tests)
module_spice                                   =  13.19 sec*proc (135 tests)
module_util                                    =   6.23 sec*proc (258 tests)
module_verilog                                 = 119.59 sec*proc (318 tests)
tcl                                            = 215.92 sec*proc (312 tests)

Total Test time (real) = 1320.97 sec

The following tests FAILED:
	3491 - StaDcalcTest.UnitDelayCalcGateDelayWithLoads (Subprocess aborted) cpp module_dcalc
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- librelane
- librelane.dist
- openroad

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openroad

---

Error logs: `aarch64-darwin`

openroad
<pre>1 warning generated.
In file included from /nix/build/nix-14401-155629099/source/src/odb/src/db/dbScanListScanInstItr.cpp:9:
In file included from /nix/build/nix-14401-155629099/source/src/odb/src/db/dbScanInst.h:12:
In file included from /nix/build/nix-14401-155629099/source/src/odb/src/db/dbInst.h:12:
In file included from /nix/build/nix-14401-155629099/source/src/odb/include/odb/dbTypes.h:11:
In file included from /nix/build/nix-14401-155629099/source/src/odb/include/odb/geom.h:18:
In file included from /nix/build/nix-14401-155629099/source/src/odb/include/odb/isotropy.h:20:
/nix/build/nix-14401-155629099/source/src/utl/include/utl/Logger.h:173:5: warning: &#x27;sprintf&#x27; is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead. [-Wdeprecated-declarations]
  173 |     sprintf(tool_id, &quot;%s-%04d&quot;, tool_names_[tool], id);
      |     ^
/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:180:1: note: &#x27;sprintf&#x27; has been explicitly marked deprecated here
  180 | __deprecated_msg(&quot;This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead.&quot;)
      | ^
/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
1 warning generated.
[ 13%] Built target db
[ 62%] Built target libabc
make: *** [Makefile:136: all] Error 2</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509411`
Commit: [`10ba57b3a28a24893fc488eabc2dd25d1b29b618`](https://github.com/NixOS/nixpkgs/commit/10ba57b3a28a24893fc488eabc2dd25d1b29b618) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10ba57b3a28a24893fc488eabc2dd25d1b29b618..pull/509411/head))
Merge: [`29d2396ebfd063af1f6eede6ec3cc975bbba1549`](https://github.com/NixOS/nixpkgs/commit/29d2396ebfd063af1f6eede6ec3cc975bbba1549)

Logs: https://github.com/gonsolo/nixpkgs-review-gha/actions/runs/24318584546

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- librelane
- librelane.dist
- openroad

---

Error logs: `x86_64-linux`

openroad
<pre>module_dcalc                                   = 178.43 sec*proc (383 tests)
module_graph                                   =  23.41 sec*proc (110 tests)
module_liberty                                 = 236.27 sec*proc (1065 tests)
module_network                                 =  18.72 sec*proc (604 tests)
module_parasitics                              =  90.92 sec*proc (216 tests)
module_power                                   =  74.27 sec*proc (93 tests)
module_sdc                                     =  59.96 sec*proc (909 tests)
module_sdf                                     =  67.46 sec*proc (125 tests)
module_search                                  = 261.27 sec*proc (1881 tests)
module_spice                                   =  13.19 sec*proc (135 tests)
module_util                                    =   6.23 sec*proc (258 tests)
module_verilog                                 = 119.59 sec*proc (318 tests)
tcl                                            = 215.92 sec*proc (312 tests)

Total Test time (real) = 1320.97 sec

The following tests FAILED:
	3491 - StaDcalcTest.UnitDelayCalcGateDelayWithLoads (Subprocess aborted) cpp module_dcalc
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- librelane
- librelane.dist
- openroad

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openroad

---

Error logs: `aarch64-darwin`

openroad
<pre>1 warning generated.
In file included from /nix/build/nix-6303-1800552306/source/src/odb/src/db/dbScanListScanInstItr.cpp:9:
In file included from /nix/build/nix-6303-1800552306/source/src/odb/src/db/dbScanInst.h:12:
In file included from /nix/build/nix-6303-1800552306/source/src/odb/src/db/dbInst.h:12:
In file included from /nix/build/nix-6303-1800552306/source/src/odb/include/odb/dbTypes.h:11:
In file included from /nix/build/nix-6303-1800552306/source/src/odb/include/odb/geom.h:18:
In file included from /nix/build/nix-6303-1800552306/source/src/odb/include/odb/isotropy.h:20:
/nix/build/nix-6303-1800552306/source/src/utl/include/utl/Logger.h:173:5: warning: &#x27;sprintf&#x27; is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead. [-Wdeprecated-declarations]
  173 |     sprintf(tool_id, &quot;%s-%04d&quot;, tool_names_[tool], id);
      |     ^
/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:180:1: note: &#x27;sprintf&#x27; has been explicitly marked deprecated here
  180 | __deprecated_msg(&quot;This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead.&quot;)
      | ^
/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
1 warning generated.
[ 13%] Built target db
[ 62%] Built target libabc
make: *** [Makefile:136: all] Error 2</pre>
