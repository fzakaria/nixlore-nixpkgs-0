From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ghcup: deprecate
Date: Wed, 21 Jan 2026 03:03:51 +0000
Message-ID: <481229.c3775914222@nixpkgs.nixlore.dev>
In-Reply-To: <481229@nixpkgs.nixlore.dev>
References: <481229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481229#issuecomment-3775914222
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree; after looking at the previous issues #385862 and #316585 I believe there is not much of a use case in NixOS. For instance, the previous issue's requirement for a global `ghcup` installation for VS Code could be satisfied [by putting relevant binaries in PATH](https://github.com/haskell/vscode-haskell?tab=readme-ov-file#requirements). 

edit: I double-checked that `ghcup` is marked broken in `broken.yaml` and `hackage-packages.nix`. I believe the `throw` message is messing with tests.
