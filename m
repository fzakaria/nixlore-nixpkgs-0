From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 11 Jul 2026 23:43:56 +0000
Message-ID: <515744.rc3565266116@nixpkgs.nixlore.dev>
In-Reply-To: <515744.rc3187585561@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.rc3187585561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3565266116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +      torchvision
> +      tqdm
> +      transformers
> +      yarl
> +    ]
> +  );
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {

comfyui is not a traditional python package and more a python script which we wrap and execute.
