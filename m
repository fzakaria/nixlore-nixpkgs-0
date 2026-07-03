From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Fri, 03 Jul 2026 22:47:32 +0000
Message-ID: <515744.rc3522084812@nixpkgs.nixlore.dev>
In-Reply-To: <515744.patch.e3f7692799e8@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.patch.e3f7692799e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3522084812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  pythonImportsCheck = [ "comfyui_frontend_package" ];
> +
> +  meta = {
> +    description = "Frontend assets for ComfyUI";
> +    homepage = "https://github.com/Comfy-Org/ComfyUI_frontend";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ caniko ];

Please set sourceProvennace.

We should build that from source but I am willing to postpone that to another PR. Maybe we can recycle things from https://github.com/NixOS/nixpkgs/pull/441841/files#diff-b6d426c5a8954be50e5ee7c502decab8dd3ed674b8900de0520d1e5ca0ccb0fb
