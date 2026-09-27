From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add declarative model management
Date: Sun, 27 Sep 2026 12:41:01 +0000
Message-ID: <559742.rc4115366493@nixpkgs.nixlore.dev>
In-Reply-To: <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
References: <559742@nixpkgs.nixlore.dev> <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559742#discussion_r4115366493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -67,6 +80,71 @@ in
> [...]
> +            options = {
> +              name = lib.mkOption {
> +                type = lib.types.str;
> +                description = ''
> +                  The model file name, used as the link name in `models/<installPath>/<name>`,
> +                  and as the `fetchurl` derivation name.
> +                  It must be unique within the same `<installPath>`,
> +                  since the module creates one symlink per model there.

```suggestion
                  The model file name, used as the link name in `models/<installPath>/<name>`.
                  It must be unique within the same `<installPath>`, to avoid conflicts.
```
