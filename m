From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-drm
Date: Thu, 16 Oct 2025 15:59:55 +0000
Message-ID: <452057.c3411579296@nixpkgs.nixlore.dev>
In-Reply-To: <452057@nixpkgs.nixlore.dev>
References: <452057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452057#issuecomment-3411579296
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > you need to add it in your nix command features with flags ` --experimental-features 'nix-command flakes'` and it should work.
> 
> yeah, tried that `$ sudo nixos-rebuild build --experimental-features 'nix-command flakes' /run/current-system/sw/bin/nixos-rebuild: unknown option `--experimental-features'`
> 
> and `$ sudo nix upgrade-nix --experimental-features 'nix-command flakes' error: Nix on NixOS must be upgraded via 'nixos-rebuild'`
> 
> so where to put those flags?

Disable nvidia in config and do a rebuild without it to have the experimental features enabled and then try to do it with nvidia then, and see if that fixes the issue.
