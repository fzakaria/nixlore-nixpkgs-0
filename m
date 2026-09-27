From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add declarative model management
Date: Sun, 27 Sep 2026 12:45:26 +0000
Message-ID: <559742.rc4115377832@nixpkgs.nixlore.dev>
In-Reply-To: <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
References: <559742@nixpkgs.nixlore.dev> <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559742#discussion_r4115377832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -67,6 +80,71 @@ in
> [...]
> +          ComfyUI models to fetch and symlink into `<dataDir>/models/<installPath>/<name>`,
> +          where `<dataDir>` is the directory set by `services.comfyui.dataDir`.
> +          Models are fetched at build time via `pkgs.fetchurl` and are not members of the nixpkgs package set,
> +          so they never enter the nixpkgs binary cache.
> +          Regular files placed manually under `<dataDir>/models/<type>/` are left untouched;
> +          only symlinks there are managed (removed and rebuilt at start).
> +          A manually placed regular file with the same name as a declared model prevents the service from starting,
> +          because the symlink cannot be created over it.

```suggestion
```
