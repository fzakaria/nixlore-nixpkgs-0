From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rest-rewrite: allow QC >= 2.17
Date: Sun, 29 Nov 2026 21:02:23 +0000
Message-ID: <595177.c7262553810@nixpkgs.nixlore.dev>
In-Reply-To: <595177@nixpkgs.nixlore.dev>
References: <595177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595177#issuecomment-7262553810
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595177`
Commit: `40ea6af0d3f27b371815b77685621e0de0c39637`

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- haskellPackages.liquidhaskell-boot
- haskellPackages.liquidhaskell

  ✅ 2 packages built:

- haskellPackages.rest-rewrite
- haskellPackages.liquid-fixpoint

---

haskellPackages.liquidhaskell-boot
<pre>        |   |                                             ^
        | unexpected &#x27;(&#x27;
        | expecting &quot;-&gt;&quot;, &quot;=&gt;&quot;, end of input, mmonoPredicateP, or predicatesP

       but got (modulo whitespace):
        | &lt;test&gt;:1:45:
        |   |
        | 1 | assume mallocForeignPtrBytes :: n:Nat -&gt; IO (ForeignPtrN a n
        |   |                                             ^
        | unexpected &#x27;(&#x27;
        | expecting &quot;-&gt;&quot;, &quot;=&gt;&quot;, bareTyArgP, end of input, mmonoPredicateP, or predicatesP

      Use -p &#x27;/assume mallocForeignPtrBytes :: n:Nat -&gt; IO (ForeignPtrN a n /&#x27; to rerun this test only.
    Missing |:                                                     OK

1 out of 81 tests failed (0.02s)
Test suite liquidhaskell-parser: FAIL
Test suite logged to:
dist/test/liquidhaskell-boot-0.9.12.2.1-liquidhaskell-parser.log
2 of 3 test suites (2 of 3 test cases) passed.</pre>
