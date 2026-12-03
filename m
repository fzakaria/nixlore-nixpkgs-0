From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipass: 2026.09.0 -> 2026.11.2
Date: Thu, 03 Dec 2026 16:26:55 +0000
Message-ID: <595683.rc4787844253@nixpkgs.nixlore.dev>
In-Reply-To: <595683.patch.4c1c35994137@nixpkgs.nixlore.dev>
References: <595683@nixpkgs.nixlore.dev> <595683.patch.4c1c35994137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595683#discussion_r4787844253
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipass/package.nix b/pkgs/by-name/ch/chipass/package.nix
> @@ -56,26 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # TestPasskeys' hardcoded signatures; request RFC 6979 signatures again.
> -    # Backported from main, remove on next version bump.
> -    (fetchpatch {
> -      name = "botan-3.14-deterministic-ecdsa.patch";
> -      url = "https://codeberg.org/ChiPass/ChiPass/commit/61e8d48334e9f840ea49737b58417fe1f273d8da.patch";
> -      hash = "sha256-+gPXFxBPOB3Xb1yhoO6fz3T1wwBniNQ/6cC8ZT7XT6A=";
> -    })
> -    (fetchpatch {

please also remove `fetchpatch` from the parameter list at the top of the file
