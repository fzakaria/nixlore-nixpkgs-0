From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildi-revenge: 26.09.12 -> 26.10.01
Date: Sun, 04 Oct 2026 12:49:48 +0000
Message-ID: <569938.rc4177670439@nixpkgs.nixlore.dev>
In-Reply-To: <569938.patch.cb6a27e60578@nixpkgs.nixlore.dev>
References: <569938@nixpkgs.nixlore.dev> <569938.patch.cb6a27e60578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569938#discussion_r4177670439
X-GitHub-Login: 71rd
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

both update scripts are now enabled. As the updater appears to need the fallback script in at least the majority of updates i would changing it to being the default script and removing the other script to reduce confusion
