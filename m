From: "Gernomaly" <Gernomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildi-revenge: 26.09.12 -> 26.10.01
Date: Sun, 04 Oct 2026 13:22:53 +0000
Message-ID: <569938.rc4177819419@nixpkgs.nixlore.dev>
In-Reply-To: <569938.rc4177670439@nixpkgs.nixlore.dev>
References: <569938@nixpkgs.nixlore.dev> <569938.rc4177670439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569938#discussion_r4177819419
X-GitHub-Login: Gernomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schildi-revenge/package.nix b/pkgs/by-name/sc/schildi-revenge/package.nix
> @@ -54,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ##### Fallback
>      ## If the update script starts missing dependencies after an update this should still work.
>      ## Unfortunately it also unnecessarily builds the entire rust crate
> -    #gradle createReleaseDistributable --write-verification-metadata sha256
> +    gradle createReleaseDistributable --write-verification-metadata sha256
>    '';

sounds like a good idea let me amend i
