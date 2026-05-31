From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nixfmt:_1.2.0_=E2=86=92_1.3.1?=
Date: Sun, 31 May 2026 09:11:52 +0000
Message-ID: <526158.c4586262704@nixpkgs.nixlore.dev>
In-Reply-To: <526158@nixpkgs.nixlore.dev>
References: <526158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526158#issuecomment-4586262704
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526158`
Commit: `32d9a71470eb865be55873bffb90637cdab6da04`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- lixPackageSets.git.nil
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil)
- lixPackageSets.stable.nil (lixPackageSets.lix_2_94.nil)
- luarocks-packages-updater
- nil
- nixfmt
- nixfmt-tree
- tests.texlive.tlpdbNix

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- lixPackageSets.git.nil
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil)
- lixPackageSets.stable.nil (lixPackageSets.lix_2_94.nil)
- luarocks-packages-updater
- nil
- nixfmt
- nixfmt-tree
- tests.texlive.tlpdbNix

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- lixPackageSets.git.nil
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil)
- lixPackageSets.stable.nil (lixPackageSets.lix_2_94.nil)
- luarocks-packages-updater
- nil
- nixfmt
- nixfmt-tree
- tests.texlive.tlpdbNix

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- lixPackageSets.git.nil
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil)
- lixPackageSets.stable.nil (lixPackageSets.lix_2_94.nil)
- luarocks-packages-updater
- nil
- nixfmt
- nixfmt-tree
- tests.texlive.tlpdbNix

---

nixfmt
<pre>&lt;built-in&gt;:1:10: error:
     error: non-portable path to file &#x27;&quot;dist/build/Nixfmt/autogen/cabal_macros.h&quot;&#x27;; specified path differs in case from file name on disk [-Werror,-Wnonportable-include-path]
        1 | #include &quot;dist/build/nixfmt/autogen/cabal_macros.h&quot;
          |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
          |          &quot;dist/build/Nixfmt/autogen/cabal_macros.h&quot;

1 error generated.
&lt;built-in&gt;:1:10: error:
     error: non-portable path to file &#x27;&quot;dist/build/Nixfmt/autogen/cabal_macros.h&quot;&#x27;; specified path differs in case from file name on disk [-Werror,-Wnonportable-include-path]
        1 | #include &quot;dist/build/nixfmt/autogen/cabal_macros.h&quot;
          |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
          |          &quot;dist/build/Nixfmt/autogen/cabal_macros.h&quot;

1 error generated.
dist/build/nixfmt/autogen/Paths_nixfmt.hs:1:1: error:
    `cc&#x27; failed in phase `Haskell C pre-processor&#x27;. (Exit code: 1)
  |
1 | {-# LANGUAGE CPP #-}
  | ^
</pre>

---

nixfmt
<pre>&lt;built-in&gt;:1:10: error:
     error: non-portable path to file &#x27;&quot;dist/build/Nixfmt/autogen/cabal_macros.h&quot;&#x27;; specified path differs in case from file name on disk [-Werror,-Wnonportable-include-path]
        1 | #include &quot;dist/build/nixfmt/autogen/cabal_macros.h&quot;
          |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
          |          &quot;dist/build/Nixfmt/autogen/cabal_macros.h&quot;

1 error generated.
&lt;built-in&gt;:1:10: error:
     error: non-portable path to file &#x27;&quot;dist/build/Nixfmt/autogen/cabal_macros.h&quot;&#x27;; specified path differs in case from file name on disk [-Werror,-Wnonportable-include-path]
        1 | #include &quot;dist/build/nixfmt/autogen/cabal_macros.h&quot;
          |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
          |          &quot;dist/build/Nixfmt/autogen/cabal_macros.h&quot;

1 error generated.
dist/build/nixfmt/autogen/Paths_nixfmt.hs:1:1: error:
    `cc&#x27; failed in phase `Haskell C pre-processor&#x27;. (Exit code: 1)
  |
1 | {-# LANGUAGE CPP #-}
  | ^
</pre>
