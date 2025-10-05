From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] industrializer: fix build
Date: Sun, 05 Oct 2025 13:43:12 +0000
Message-ID: <448765.rc2404491974@nixpkgs.nixlore.dev>
In-Reply-To: <448765.rc2404482735@nixpkgs.nixlore.dev>
References: <448765@nixpkgs.nixlore.dev> <448765.rc2404482735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448765#discussion_r2404491974
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/industrializer/package.nix b/pkgs/by-name/in/industrializer/package.nix
> @@ -48,8 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    strictDeps = true;
> -
> -  preConfigure = "./autogen.sh";
> +

https://github.com/user-attachments/assets/46246b5d-284e-48f9-8401-3a0c019420bc
There were 2 spaces indeed
