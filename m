From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnunet: 0.24.3 -> 0.25.0; libgnunetchat: 0.5.3 -> 0.6.0
Date: Thu, 18 Sep 2025 07:57:53 +0000
Message-ID: <443966.c3305964455@nixpkgs.nixlore.dev>
In-Reply-To: <443966@nixpkgs.nixlore.dev>
References: <443966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443966#issuecomment-3305964455
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443966`
Commit: [`6f59c7eb0d823a40acd62296389e85b1ba046395`](https://github.com/NixOS/nixpkgs/commit/6f59c7eb0d823a40acd62296389e85b1ba046395) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f59c7eb0d823a40acd62296389e85b1ba046395..pull/443966/head))
Merge: [`2ed2effb2506c7be0ffd19acb200d985bf6763be`](https://github.com/NixOS/nixpkgs/commit/2ed2effb2506c7be0ffd19acb200d985bf6763be)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/17821769210

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- gnunet
- gnunet-gtk
- gnunet-messenger-cli
- libgnunetchat
- taler-challenger
- taler-exchange
- taler-mdb
- taler-merchant
- taler-sync
- taler-twister

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- gnunet
- gnunet-gtk
- gnunet-messenger-cli
- libgnunetchat
- taler-challenger
- taler-exchange
- taler-mdb
- taler-merchant
- taler-sync
- taler-twister

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- gnunet
- gnunet-gtk
- gnunet-messenger-cli
- libgnunetchat

---

Error logs: `x86_64-darwin`

gnunet
<pre>      | ^
../src/lib/testing/testing_api_cmd_exec.c:217:1: error: conflicting types for &#x27;GNUNET_TESTING_cmd_exec_va&#x27;
  217 | GNUNET_TESTING_cmd_exec_va (
      | ^
../src/include/gnunet_testing_lib.h:697:1: note: previous declaration is here
  697 | GNUNET_TESTING_cmd_exec_va (
      | ^
2 errors generated.
[76/795] Compiling C object src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_finish.c.o
FAILED: [code=1] src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_finish.c.o
clang -Isrc/lib/testing/libgnunettesting.3.dylib.p -Isrc/lib/testing -I../src/lib/testing -Isrc/include -I../src/include -I. -I.. -fdiagnostics-color=always -Wall -Winvalid-pch -D_GNU_SOURCE -DGNUNET_GTK_EXTRA_LOGGING=0 -DGETTEXT_PACKAGE=gnunet -DHAVE_CONFIG_H -fno-strict-aliasing -Wno-address-of-packed-member -Wno-tautological-constant-out-of-range-compare -DDARWIN -D_APPLE_C_SOURCE -D__APPLE_USE_RFC_3542 -fno-common -MD -MQ src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_finish.c.o -MF src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_finish.c.o.d -o src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_finish.c.o -c ../src/lib/testing/testing_api_cmd_finish.c
../src/lib/testing/testing_api_cmd_finish.c:188:1: error: conflicting types for &#x27;GNUNET_TESTING_cmd_finish&#x27;
  188 | GNUNET_TESTING_cmd_finish (
      | ^
../src/include/gnunet_testing_lib.h:644:1: note: previous declaration is here
  644 | GNUNET_TESTING_cmd_finish (
      | ^
1 error generated.
[77/795] Generating symbol file src/lib/util/libgnunetutil.18.dylib.p/libgnunetutil.18.dylib.symbols
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- gnunet
- gnunet-gtk
- gnunet-messenger-cli
- libgnunetchat

---

Error logs: `aarch64-darwin`

gnunet
<pre>      | ^
1 error generated.
[77/795] Compiling C object src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_exec.c.o
FAILED: [code=1] src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_exec.c.o
clang -Isrc/lib/testing/libgnunettesting.3.dylib.p -Isrc/lib/testing -I../src/lib/testing -Isrc/include -I../src/include -I. -I.. -fdiagnostics-color=always -Wall -Winvalid-pch -D_GNU_SOURCE -DGNUNET_GTK_EXTRA_LOGGING=0 -DGETTEXT_PACKAGE=gnunet -DHAVE_CONFIG_H -fno-strict-aliasing -Wno-address-of-packed-member -Wno-tautological-constant-out-of-range-compare -DDARWIN -D_APPLE_C_SOURCE -D__APPLE_USE_RFC_3542 -fno-common -MD -MQ src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_exec.c.o -MF src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_exec.c.o.d -o src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_exec.c.o -c ../src/lib/testing/testing_api_cmd_exec.c
../src/lib/testing/testing_api_cmd_exec.c:187:1: error: conflicting types for &#x27;GNUNET_TESTING_cmd_exec&#x27;
  187 | GNUNET_TESTING_cmd_exec (
      | ^
../src/include/gnunet_testing_lib.h:684:1: note: previous declaration is here
  684 | GNUNET_TESTING_cmd_exec (
      | ^
../src/lib/testing/testing_api_cmd_exec.c:217:1: error: conflicting types for &#x27;GNUNET_TESTING_cmd_exec_va&#x27;
  217 | GNUNET_TESTING_cmd_exec_va (
      | ^
../src/include/gnunet_testing_lib.h:697:1: note: previous declaration is here
  697 | GNUNET_TESTING_cmd_exec_va (
      | ^
2 errors generated.
[78/795] Compiling C object src/lib/testing/libgnunettesting.3.dylib.p/testing_api_cmd_get_topo.c.o
ninja: build stopped: subcommand failed.</pre>
