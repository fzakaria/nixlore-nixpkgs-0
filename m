From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firewalld: fix filenames under share/locale/*/LC_MESSAGES, enable parallel building
Date: Wed, 07 Oct 2026 14:09:52 +0000
Message-ID: <571323.rc4207934709@nixpkgs.nixlore.dev>
In-Reply-To: <571323.rc4207730733@nixpkgs.nixlore.dev>
References: <571323@nixpkgs.nixlore.dev> <571323.rc4207730733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571323#discussion_r4207934709
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
> @@ -60,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ./respect-xml-catalog-files-var.patch
>      ./specify-localedir.patch
>  
> -    ./gettext-0.25.patch

Also, it seems that [Arch Linux have this exact patch](https://gitlab.archlinux.org/archlinux/packaging/packages/firewalld/-/blob/main/fix_gettext_domain.patch?ref_type=heads), if you are taking the patch from there, add a comment.
