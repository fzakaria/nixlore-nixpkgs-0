From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraftia: use installFonts
Date: Sun, 29 Mar 2026 22:29:16 +0000
Message-ID: <504832.rc3006862627@nixpkgs.nixlore.dev>
In-Reply-To: <504832.patch.64b2a9b1d473@nixpkgs.nixlore.dev>
References: <504832@nixpkgs.nixlore.dev> <504832.patch.64b2a9b1d473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504832#discussion_r3006862627
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minecraftia/package.nix b/pkgs/by-name/mi/minecraftia/package.nix
> @@ -14,13 +15,11 @@ stdenvNoCC.mkDerivation {
>      stripRoot = false;
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> +  outputs = [
> +    "out"
> +  ];

output is implicitely `out` by default
```suggestion
```
