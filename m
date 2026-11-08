From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] botan3: 3.12.0 -> 3.13.0
Date: Sun, 08 Nov 2026 13:47:04 +0000
Message-ID: <584942.c6722278087@nixpkgs.nixlore.dev>
In-Reply-To: <584942@nixpkgs.nixlore.dev>
References: <584942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584942#issuecomment-6722278087
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584942`
Commit: `e2dfae31004a75dcbc4f44099f7b02ef234f08eb`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- botanEsdm
- esdm

  ✅ 13 packages built:

- botan3
- python314Packages.botan3
- emiluaPlugins.botan
- biboumi
- rnp
- haskellPackages.botan-bindings
- python313Packages.botan3
- haskellPackages.botan-low
- chipass
- qownnotes
- keepassxc
- corectrl
- rehex

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- haskellPackages.botan-low

  ✅ 14 packages built:

- biboumi
- python313Packages.botan3
- botan3
- python314Packages.botan3
- botanEsdm
- haskellPackages.botan-bindings
- esdm
- emiluaPlugins.botan
- rnp
- chipass
- qownnotes
- keepassxc
- corectrl
- rehex

---
### `aarch64-darwin`

  ✅ 9 packages built:

- botan3
- haskellPackages.botan-low
- haskellPackages.botan-bindings
- keepassxc
- python313Packages.botan3
- rehex
- python314Packages.botan3
- qownnotes
- rnp

---

esdm
<pre>54/63 esdm:RPC call get_seed_test                                 SKIP            0.00s   exit status 77
55/63 esdm:RPC call status_test                                   SKIP            0.00s   exit status 77
56/63 esdm:RPC call ent_lvl_test                                  SKIP            0.00s   exit status 77
57/63 esdm:RPC call seed_lvl_test                                 SKIP            0.00s   exit status 77
58/63 esdm:OpenSSL 3.x RNG Provider - simple random               SKIP            0.01s   exit status 77
59/63 esdm:OpenSSL 3.x RNG Provider - instance pr                 SKIP            0.01s   exit status 77
60/63 esdm:OpenSSL 3.x RNG Provider - instance full               SKIP            0.01s   exit status 77
61/63 esdm:OpenSSL 3.x SEED-SRC Provider - simple random          SKIP            0.00s   exit status 77
62/63 esdm:OpenSSL 3.x SEED-SRC Provider - instance pr            SKIP            0.00s   exit status 77
63/63 esdm:OpenSSL 3.x SEED-SRC Provider - instance full          SKIP            0.00s   exit status 77

Summary of Failures:

30/63 esdm:ES CPU                                         FAIL            0.01s   (exit status 254 or 0xfe)

Ok:                6
Fail:              1
Skipped:           56

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---

haskellPackages.botan-low
<pre>[39 of 39] Compiling Main             ( test/Main.hs, dist/build/test/test-tmp/Main.o )
[40 of 40] Linking dist/build/test/test
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
Running 1 test suites...
Test suite test: RUNNING...
Invalid option `--skip&#x27;

Usage: test [(-p|--pattern PATTERN)] [-t|--timeout DURATION] [--hide-progress]
            [-l|--list-tests] [-j|--num-threads NUMBER] [-q|--quiet]
            [--hide-successes] [--min-duration-to-report DURATION]
            [--color never|always|auto] [--ansi-tricks ARG]
            [--quickcheck-tests NUMBER] [--quickcheck-replay SEED]
            [--quickcheck-show-replay] [--quickcheck-max-size NUMBER]
            [--quickcheck-max-ratio NUMBER] [--quickcheck-verbose]
            [--quickcheck-shrinks NUMBER] [--quickcheck-timeout DURATION]
            [--treat-pending-as ARG] [--smallcheck-depth NUMBER]
Test suite test: FAIL
Test suite logged to: dist/test/botan-low-0.2.0.1-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>
