From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: Remove usage of AUR from packages marked as secure
Date: Tue, 04 Aug 2026 18:53:27 +0000
Message-ID: <549179.rc3715330190@nixpkgs.nixlore.dev>
In-Reply-To: <549179.patch.61b89f4d38d9@nixpkgs.nixlore.dev>
References: <549179@nixpkgs.nixlore.dev> <549179.patch.61b89f4d38d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179#discussion_r3715330190
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtkimageview/package.nix b/pkgs/by-name/gt/gtkimageview/package.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
>        interpolation; GIF animation support.
>      '';
>  
> +    knownVulnerabilities = [ "using a package soure from a compromised upstream (AUR)" ];

And this one, maybe we can just fetch it from its repo at `meta.homepage` instead?
