From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.9.0 -> 2.9.1
Date: Mon, 07 Dec 2026 23:07:37 +0000
Message-ID: <598979.c7499016740@nixpkgs.nixlore.dev>
In-Reply-To: <598979@nixpkgs.nixlore.dev>
References: <598979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598979#issuecomment-7499016740
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598979`
Commit: `86f7d850bd69ccd598f740ba015588afec69e7f5`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- haskellPackages.hasktorch-zoo

  ❌ 1 package failed to build:

- haskellPackages.ihaskell-dataframe

  ✅ 5 packages built:

- libtorch-bin
- haskellPackages.libtorch-ffi
- in-formant
- haskellPackages.hasktorch
- haskellPackages.dataframe-hasktorch

---

haskellPackages.ihaskell-dataframe
<pre>No pkg-config found
Using runghc version 9.12.4.20261102 found on system at:
/nix/store/7337d9saaqw6qpwcqb4042mmdz8ic38n-ghc-9.12.4.20261102/bin/runghc-9.12.4.20261102
Using strip version 2.46 found on system at:
/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/strip
Using tar found on system at:
/nix/store/6xafji89ryqvxiv7p1ld5a5c0hqyyhcn-gnutar-1.35/bin/tar
No uhc found
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Preprocessing library for ihaskell-dataframe-0.1.0.0...
Building library for ihaskell-dataframe-0.1.0.0...
[1 of 2] Compiling IHaskell.Display.Dataframe ( src/IHaskell/Display/Dataframe.hs, dist/build/IHaskell/Display/Dataframe.o, dist/build/IHaskell/Display/Dataframe.dyn_o )
src/IHaskell/Display/Dataframe.hs:7:36: error: [8;;https://errors.haskell.org/messages/GHC-61689GHC-616898;;]
    Module ‘DataFrame.Display.Web.Plot’ does not export ‘HtmlPlot(..)’.
  |
7 | import DataFrame.Display.Web.Plot (HtmlPlot(..))
  |                                    ^^^^^^^^^^^^

[2 of 2] Compiling Paths_ihaskell_dataframe ( dist/build/autogen/Paths_ihaskell_dataframe.hs, dist/build/Paths_ihaskell_dataframe.o, dist/build/Paths_ihaskell_dataframe.dyn_o )</pre>

ihaskell-dataframe already fails on master: dataframe-viz no longer exports `HtmlPlot`.
