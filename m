From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Thu, 07 May 2026 11:44:40 +0000
Message-ID: <515744.rc3201149801@nixpkgs.nixlore.dev>
In-Reply-To: <515744.patch.c7058321aa70@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.patch.c7058321aa70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3201149801
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      alembic
> +      av
> +      blake3
> +      comfy-aimdo
> +      comfy-kitchen
> +      comfyui-embedded-docs
> +      comfyui-frontend-package
> +      comfyui-manager

IMO there should be a version without manager.
I manage comfy plugins via nix and don't want the extra code that could grab any other arbitrary project.

` withManager ? false` (or inverted)
