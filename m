From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] gnome: add cpe information
Date: Sat, 14 Nov 2026 19:03:29 +0000
Message-ID: <587903.rc4575221710@nixpkgs.nixlore.dev>
In-Reply-To: <587903.rc4570748965@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev> <587903.rc4570748965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903#discussion_r4575221710
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
> @@ -126,6 +126,9 @@ stdenv.mkDerivation (finalAttrs: {
>        # Some stragglers
>        lib.licenses.gpl2Plus
>      ];
> +    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" finalAttrs.version // {
> +      product = "gnome_keyring";

My suggestion would be to merge this PR and figure out the exact right thing later.
