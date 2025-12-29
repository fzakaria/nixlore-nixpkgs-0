From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.MIP: fix broken, disable tests
Date: Mon, 29 Dec 2025 00:31:28 +0000
Message-ID: <474911.c3695179922@nixpkgs.nixlore.dev>
In-Reply-To: <474911@nixpkgs.nixlore.dev>
References: <474911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474911#issuecomment-3695179922
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know `MIP-glpk` will be newly broken instead of transitively broken; but I don't have a hydra build to link to.

Am I supposed to add it to `broken.yaml` myself or let the build system do it's thing?

> --------- Report for 'x86_64-linux' ---------
> 8 packages marked as broken and skipped:
> haskellPackages.ersatz-toysat haskellPackages.ersatz-toysat.doc haskellPackages.qhull haskellPackages.qhull.doc haskellPackages.satchmo-toysat haskellPackages.satchmo-toysat.doc haskellPackages.toysolver haskellPackages.toysolver.doc
>
> 2 packages failed to build:
> haskellPackages.MIP-glpk haskellPackages.MIP-glpk.doc
>
> 4 packages built:
> haskell.package-list haskellPackages.MIP haskellPackages.MIP.doc nixpkgs-manual
