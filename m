From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 04 Jul 2026 09:35:19 +0000
Message-ID: <515744.rc3522933703@nixpkgs.nixlore.dev>
In-Reply-To: <515744.rc3522084812@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.rc3522084812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3522933703
X-GitHub-Login: caniko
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

Added `sourceProvenance = [ lib.sourceTypes.binaryPrebuilt ]` in 8124ed910 with a note that building from source is tracked as follow-up (see nixpkgs#441841).
