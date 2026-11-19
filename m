From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poptracker: 0.35.4 -> 0.36.0
Date: Thu, 19 Nov 2026 16:56:45 +0000
Message-ID: <590491.rc4632149942@nixpkgs.nixlore.dev>
In-Reply-To: <590491.rc4632114775@nixpkgs.nixlore.dev>
References: <590491@nixpkgs.nixlore.dev> <590491.rc4632114775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590491#discussion_r4632149942
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -55,28 +59,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  installPhase = ''
> -    runHook preInstall
> -    install -m555 -Dt $out/bin build/*/poptracker
> -    install -m444 -Dt $out/share/poptracker assets/*
> -    rm $out/share/poptracker/cacert.pem
> -    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/poptracker/cacert.pem
> +  doCheck = true;

Done, thank you!
