From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 25 Jul 2026 14:56:24 +0000
Message-ID: <515744.rc3650368645@nixpkgs.nixlore.dev>
In-Reply-To: <515744.patch.c7058321aa70@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.patch.c7058321aa70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3650368645
X-GitHub-Login: anund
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

Generates this info message without adding `pyopengl-accelerate`:
```
[INFO] No OpenGL_accelerate module loaded: No module named 'OpenGL_accelerate'
```
