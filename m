From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.darcs: drop unused fgl
Date: Fri, 24 Jul 2026 21:04:28 +0000
Message-ID: <543351.c5074392101@nixpkgs.nixlore.dev>
In-Reply-To: <543351@nixpkgs.nixlore.dev>
References: <543351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543351#issuecomment-5074392101
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543351`
Commit: `744f5171ebe0395ae127420873d1327488252154`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- cabal2nix
- darcs
- darcs-to-git
- haskellPackages.darcs
- hydra
- luarocks-packages-updater
- nix-prefetch-darcs
- nix-prefetch-scripts
- nix-update-source
- nixtamal

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- cabal2nix
- darcs
- darcs-to-git
- haskellPackages.darcs
- hydra
- luarocks-packages-updater
- nix-prefetch-darcs
- nix-prefetch-scripts
- nix-update-source
- nixtamal

---
### `aarch64-darwin`

  :white_check_mark: 9 packages built:

- cabal2nix
- darcs
- darcs-to-git
- haskellPackages.darcs
- luarocks-packages-updater
- nix-prefetch-darcs
- nix-prefetch-scripts
- nix-update-source
- nixtamal

---

I'm running some cross builds, but I need to find a failing one first, since the PR's checklist doesn't mention the cross build that was tested :/

The code comment says this is about cross-compilation and TemplateHaskell, however a lot of cross cases actually support TemplateHaskell, because we're running iserv-proxy to handle it when an emulator is available.
