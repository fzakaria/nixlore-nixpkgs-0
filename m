From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] gnome: add cpe information
Date: Fri, 20 Nov 2026 08:36:33 +0000
Message-ID: <587903.rc4640217094@nixpkgs.nixlore.dev>
In-Reply-To: <587903.rc4570748965@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev> <587903.rc4570748965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903#discussion_r4640217094
X-GitHub-Login: thunze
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

> Good afternoon,
>
> Thank you for bringing this to our attention. We appreciate community input in order to provide the most accurate and up-to-date information as possible. After reviewing publicly available information we have made the appropriate modifications to the CPE dictionary. We have chosen to continue with the product being listed as "gnome_keyring". The CVEs have been updated with the correct CPE string. Please allow up to 24 hours for the changes to be reflected on the website and in the data feeds.
>
> V/r,
> Hope
> Common Platform Enumeration Team
> National Institute of Standards and Technology (NIST)
> cpe_dictionary@nist.gov

TL;DR: `gnome-keyring` is gone, `gnome_keyring` stays, so no further changes are needed on our end.
