From: "bvcxza" <bvcxza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.61.0 -> 3.0.0
Date: Sun, 01 Nov 2026 21:23:26 +0000
Message-ID: <577836.rc4437410095@nixpkgs.nixlore.dev>
In-Reply-To: <577836.rc4432747427@nixpkgs.nixlore.dev>
References: <577836@nixpkgs.nixlore.dev> <577836.rc4432747427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577836#discussion_r4437410095
X-GitHub-Login: bvcxza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i2/i2pd/package.nix b/pkgs/by-name/i2/i2pd/package.nix
> @@ -35,16 +32,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  enableParallelBuilding = true;
> +  preConfigure = ''
> +    cd build
> +  '';
>  
> -  installPhase = ''
> -    install -D i2pd $out/bin/i2pd
> +  preInstallPhase = ''

Done
