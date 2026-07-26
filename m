From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sun, 26 Jul 2026 06:14:14 +0000
Message-ID: <515744.rc3651904203@nixpkgs.nixlore.dev>
In-Reply-To: <515744.patch.c7058321aa70@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.patch.c7058321aa70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3651904203
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +  patches = [ ./use-writable-runtime-paths.patch ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/comfyui $out/bin
> +    cp -r . $out/share/comfyui

Perhaps some tidying up following this example: https://github.com/floxrox/build-comfyui/blob/bbc2f8b7162f1c9e7c844280600f4de012b6f251/.flox/pkgs/comfyui-complete.nix#L232-L242
