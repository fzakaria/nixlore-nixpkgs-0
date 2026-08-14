From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-static: patch to use ram over memory
Date: Fri, 14 Aug 2026 08:19:49 +0000
Message-ID: <552197.c5291135625@nixpkgs.nixlore.dev>
In-Reply-To: <552197@nixpkgs.nixlore.dev>
References: <552197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552197#issuecomment-5291135625
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552197`
Commit: `627ee75703dba57ca1ca3fa69254f00511604e5a`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- datalad
- datalad-gooey (python314Packages.datalad-gooey)
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- haskellPackages.yesod-auth-simple
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python313Packages.git-annex-adapter
- python313Packages.heudiconv
- python314Packages.datalad
- python314Packages.datalad-next
- python314Packages.git-annex-adapter
- python314Packages.heudiconv

  :white_check_mark: 7 packages built:

- haskellPackages.classy-prelude-yesod
- haskellPackages.fluffy
- haskellPackages.hledger-web
- haskellPackages.yesod-middleware-csp
- haskellPackages.yesod-static
- hledger-web
- tamarin-prover

---

git-annex
<pre>[245 of 757] Compiling Types.StallDetection ( Types/StallDetection.hs, dist/build/git-annex/git-annex-tmp/Types/StallDetection.o, dist/build/git-annex/git-annex-tmp/Types/StallDetection.dyn_o )
[246 of 757] Compiling Types.Distribution ( Types/Distribution.hs, dist/build/git-annex/git-annex-tmp/Types/Distribution.o, dist/build/git-annex/git-annex-tmp/Types/Distribution.dyn_o )
[247 of 757] Compiling Types.Difference ( Types/Difference.hs, dist/build/git-annex/git-annex-tmp/Types/Difference.o, dist/build/git-annex/git-annex-tmp/Types/Difference.dyn_o )
[248 of 757] Compiling Git.GCrypt       ( Git/GCrypt.hs, dist/build/git-annex/git-annex-tmp/Git/GCrypt.o, dist/build/git-annex/git-annex-tmp/Git/GCrypt.dyn_o )
[249 of 757] Compiling Git.CurrentRepo  ( Git/CurrentRepo.hs, dist/build/git-annex/git-annex-tmp/Git/CurrentRepo.o, dist/build/git-annex/git-annex-tmp/Git/CurrentRepo.dyn_o )
[250 of 757] Compiling Git.Credential   ( Git/Credential.hs, dist/build/git-annex/git-annex-tmp/Git/Credential.o, dist/build/git-annex/git-annex-tmp/Git/Credential.dyn_o )
Git/Credential.hs:23:1: warning: [8;;https://errors.haskell.org/messages/GHC-66111GHC-661118;;] [-Wunused-imports]
    The import of ‘Network.HTTP.Types.Header’ is redundant
      except perhaps to import instances from ‘Network.HTTP.Types.Header’
    To import instances alone, use: import Network.HTTP.Types.Header()
   |
23 | import Network.HTTP.Types.Header
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

[251 of 757] Compiling Git.ConfigTypes  ( Git/ConfigTypes.hs, dist/build/git-annex/git-annex-tmp/Git/ConfigTypes.o, dist/build/git-annex/git-annex-tmp/Git/ConfigTypes.dyn_o )
[252 of 757] Compiling Git.Branch       ( Git/Branch.hs, dist/build/git-annex/git-annex-tmp/Git/Branch.o, dist/build/git-annex/git-annex-tmp/Git/Branch.dyn_o )
[257 of 757] Compiling Git.Repair       ( Git/Repair.hs, dist/build/git-annex/git-annex-tmp/Git/Repair.o, dist/build/git-annex/git-annex-tmp/Git/Repair.dyn_o )
[258 of 757] Compiling Git.Merge        ( Git/Merge.hs, dist/build/git-annex/git-annex-tmp/Git/Merge.o, dist/build/git-annex/git-annex-tmp/Git/Merge.dyn_o )
[259 of 757] Compiling Git.AutoCorrect  ( Git/AutoCorrect.hs, dist/build/git-annex/git-annex-tmp/Git/AutoCorrect.o, dist/build/git-annex/git-annex-tmp/Git/AutoCorrect.dyn_o )
[695 of 757] Compiling Utility.Yesod    ( Utility/Yesod.hs, dist/build/git-annex/git-annex-tmp/Utility/Yesod.o, dist/build/git-annex/git-annex-tmp/Utility/Yesod.dyn_o )</pre>
