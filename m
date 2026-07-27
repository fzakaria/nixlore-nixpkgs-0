From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Mon, 27 Jul 2026 21:31:50 +0000
Message-ID: <515744.rc3661051052@nixpkgs.nixlore.dev>
In-Reply-To: <515744.rc3651904203@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.rc3651904203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3661051052
X-GitHub-Login: SuperSandro2000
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

I decided to copy them instead as this will make it quite a lot easier to use comfyui.
