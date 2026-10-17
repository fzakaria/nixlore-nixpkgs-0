From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libloot: 0.25.5 -> 0.29.6; limo: unbreak with newer libloot
Date: Sat, 17 Oct 2026 22:07:17 +0000
Message-ID: <575387.rc4304707980@nixpkgs.nixlore.dev>
In-Reply-To: <575387.rc4304644214@nixpkgs.nixlore.dev>
References: <575387@nixpkgs.nixlore.dev> <575387.rc4304644214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575387#discussion_r4304707980
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
> @@ -63,142 +52,46 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  preConfigure = ''
> +    cd cpp
> +  '';
> +
>    postConfigure = lib.optionalString finalAttrs.finalPackage.doCheck ''
>      cp -r --no-preserve=all ${finalAttrs.passthru.testing-plugins} ../testing-plugins

Done
