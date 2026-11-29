From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rest-rewrite: allow QC >= 2.17
Date: Sun, 29 Nov 2026 20:05:22 +0000
Message-ID: <595177.c7261796969@nixpkgs.nixlore.dev>
In-Reply-To: <595177@nixpkgs.nixlore.dev>
References: <595177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595177#issuecomment-7261796969
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595177`
Commit: `40ea6af0d3f27b371815b77685621e0de0c39637`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- haskellPackages.liquidhaskell-boot
- haskellPackages.liquidhaskell

  ✅ 2 packages built:

- haskellPackages.rest-rewrite
- haskellPackages.liquid-fixpoint

---

haskellPackages.liquidhaskell-boot
<pre>WiredIn names
  derivingClasses: OK

All 1 tests passed (0.00s)
Test suite wiredin-tests: PASS
Test suite logged to:
dist/test/liquidhaskell-boot-0.9.12.2.1-wiredin-tests.log
Test suite ghc-api-tests: RUNNING...
GHC API
  apiComments:              OK
  caseDesugaring:           OK (0.07s)
  numericLiteralDesugaring: OK (0.01s)
  dollarDesugaring:         OK
  localBindingsDesugaring:  OK (0.02s)

All 5 tests passed (0.11s)
Test suite ghc-api-tests: PASS
Test suite logged to:
dist/test/liquidhaskell-boot-0.9.12.2.1-ghc-api-tests.log
2 of 3 test suites (2 of 3 test cases) passed.</pre>
