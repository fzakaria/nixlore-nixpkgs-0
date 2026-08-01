From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 01 Aug 2026 18:57:26 +0000
Message-ID: <548162.rc3696377236@nixpkgs.nixlore.dev>
In-Reply-To: <548162.patch.ae4f0e4e31d5@nixpkgs.nixlore.dev>
References: <548162@nixpkgs.nixlore.dev> <548162.patch.ae4f0e4e31d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548162#discussion_r3696377236
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projecteur/package.nix b/pkgs/by-name/pr/projecteur/package.nix

`projecteur` has a hash mismatch

```
this path will be fetched (417.2 KiB download, 1.0 MiB unpacked):
  /nix/store/n30a6q6cg3mv6l1kfg88dbyfrncl3fas-source
copying path '/nix/store/n30a6q6cg3mv6l1kfg88dbyfrncl3fas-source' from 'https://cache.nixos.org'
source> checking outputs of '/nix/store/64ln6lz8qgswqdcz7p2akmbw59818qsd-source.drv'
source> structuredAttrs is enabled
source> 
source> trying https://github.com/gbin/Projecteur/archive/refs/tags/v0.10.tar.gz
source>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
source>                                  Dload  Upload  Total   Spent   Left   Speed
source>   0      0   0      0   0      0      0      0                              0
source> 100 453.8k   0 453.8k   0      0 627.6k      0                              0
error: hash mismatch in fixed-output derivation '/nix/store/64ln6lz8qgswqdcz7p2akmbw59818qsd-source.drv':
         specified: sha256-F7o93rBjrDTmArTIz8RB/uGBOYE6ny/U7ppk+jEhM5A=
            got:    sha256-4g0h46kKOyk7r0bF9l4T28NAE/NEjtYjdPfLZUsGK/M=
┏━ 1 Errors: 
┃ error: hash mismatch in fixed-output derivation '/nix/store/64ln6lz8qgswqdcz7p2akmbw59818qsd-source.drv':
┃          specified: sha256-F7o93rBjrDTmArTIz8RB/uGBOYE6ny/U7ppk+jEhM5A=
┃             got:    sha256-4g0h46kKOyk7r0bF9l4T28NAE/NEjtYjdPfLZUsGK/M=
┣━ Dependency Graph:
┃ ⚠ source failed with hash mismatch after ⏱ 0s 
┣━━━ Downloads       │ Host                                                
┃        │     │     │       localhost                                     
┃        │ ↓ 1 │     │ cache.nixos.org (https)                             
┗━ ∑ ↓ 0 │ ↓ 1 │ ⏸ 0 │ ⚠ Exited after 1 build failures at 20:54:55 after 2s
projecteur: failed
```
