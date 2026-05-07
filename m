From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Thu, 07 May 2026 19:43:50 +0000
Message-ID: <515744.rc3204254478@nixpkgs.nixlore.dev>
In-Reply-To: <515744.rc3201149801@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.rc3201149801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3204254478
X-GitHub-Login: caniko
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

Done in 469943fbc344. `comfyui` now defaults to the Manager-free build and users can opt in with `comfyui.override { withManager = true; }`. I also added `comfyui.tests.withManager` so the Manager-enabled variant stays covered, and verified the default closure has no `comfyui-manager` path.
