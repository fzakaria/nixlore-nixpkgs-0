From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: Remove usage of AUR from packages marked as secure
Date: Tue, 04 Aug 2026 19:13:47 +0000
Message-ID: <549179.rc3715469144@nixpkgs.nixlore.dev>
In-Reply-To: <549179.rc3715330190@nixpkgs.nixlore.dev>
References: <549179@nixpkgs.nixlore.dev> <549179.rc3715330190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179#discussion_r3715469144
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtkimageview/package.nix b/pkgs/by-name/gt/gtkimageview/package.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
>        interpolation; GIF animation support.
>      '';
>  
> +    knownVulnerabilities = [ "using a package soure from a compromised upstream (AUR)" ];

This package is abandoned anyway and pending removal soon-ish. I asume there's some reason here we used the AUR and not upstream?
