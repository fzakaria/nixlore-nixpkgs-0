From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: 5.0.0 -> 5.1.1
Date: Tue, 22 Jul 2025 14:08:49 +0000
Message-ID: <427457.rc2222663298@nixpkgs.nixlore.dev>
In-Reply-To: <427457.patch.c87da712e4ee@nixpkgs.nixlore.dev>
References: <427457@nixpkgs.nixlore.dev> <427457.patch.c87da712e4ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427457#discussion_r2222663298
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
> @@ -30,7 +30,7 @@ python3Packages.buildPythonApplication {
>      owner = "tractor";
>      repo = "tractor";
>      tag = version;
> -    hash = "sha256-KyVL3dFofoi2TRtZo557X9P/RD16v94VuWdtdAskZk4=";
> +    hash = "sha256-pyGDxHOpaZutUhXRwGAN77fGNn68EWIGgWu80avkuSI=";
>    };
>  
>    patches = [ ./fix-gsettings-schema.patch ];

I don't remember why `fix-gsettings-schema.patch` patch is needed. It has a runtime behavior that I couldn't reproduce.
