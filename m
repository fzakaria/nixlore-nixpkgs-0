From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] botan3: 3.12.0 -> 3.13.0
Date: Sun, 08 Nov 2026 14:02:01 +0000
Message-ID: <584942.r5818171308@nixpkgs.nixlore.dev>
In-Reply-To: <584942@nixpkgs.nixlore.dev>
References: <584942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584942#pullrequestreview-5818171308
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, failure does not seem related.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584942`
Commit: `e2dfae31004a75dcbc4f44099f7b02ef234f08eb`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- haskellPackages.botan-low

  ✅ 14 packages built:

- biboumi
- botan3
- botanEsdm
- chipass
- corectrl
- emiluaPlugins.botan
- esdm
- haskellPackages.botan-bindings
- keepassxc
- python313Packages.botan3
- python314Packages.botan3
- qownnotes
- rehex
- rnp

---

haskellPackages.botan-low
<pre>[40 of 40] Linking dist/build/test/test
buildPhase completed in 3 minutes 36 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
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

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
