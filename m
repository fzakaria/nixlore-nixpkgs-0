From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Mon, 27 Jul 2026 20:28:17 +0000
Message-ID: <515744.rc3660671360@nixpkgs.nixlore.dev>
In-Reply-To: <515744.rc3650368645@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.rc3650368645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3660671360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +      filelock
> +      kornia
> +      numpy
> +      pillow
> +      psutil
> +      pydantic
> +      pydantic-settings
> +      pyopengl

That is a known upstream warning and it is harmless. Comfyui replaces that part and that warning is silenced in the next update.
