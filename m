From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disk_indicator: fix version, license
Date: Thu, 30 Jul 2026 19:43:37 +0000
Message-ID: <546923.rc3685745287@nixpkgs.nixlore.dev>
In-Reply-To: <546923.patch.96539b04e122@nixpkgs.nixlore.dev>
References: <546923@nixpkgs.nixlore.dev> <546923.patch.96539b04e122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546923#discussion_r3685745287
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disk_indicator/package.nix b/pkgs/by-name/di/disk_indicator/package.nix
> @@ -18,30 +22,27 @@ stdenv.mkDerivation {
> [...]
>  
>    installPhase = ''
>      runHook preInstall
> -
> -    mkdir -p "$out/bin"
> -    cp ./disk_indicator "$out/bin/"
> -
> +    mkdir -p $out/bin

This one is no longer needed with `installBin`, iirc
