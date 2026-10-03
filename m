From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Sat, 03 Oct 2026 16:06:10 +0000
Message-ID: <568656.rc4173854208@nixpkgs.nixlore.dev>
In-Reply-To: <568656.patch.a49937383d1b@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev> <568656.patch.a49937383d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#discussion_r4173854208
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdht/package.nix b/pkgs/by-name/li/libdht/package.nix
> @@ -40,7 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "BitTorrent DHT library";
>      homepage = "https://www.irif.fr/~jch/software/bittorrent/";
>      license = lib.licenses.mit;
> -    platforms = lib.platforms.unix;
> +    # Build and install phases probably need minor adaptation to
> +    # get working on darwin.

```suggestion
    # get working on darwin or other platforms.
```
