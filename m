From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firewalld: fix filenames under share/locale/*/LC_MESSAGES, enable parallel building
Date: Wed, 07 Oct 2026 14:11:27 +0000
Message-ID: <571323.rc4207952307@nixpkgs.nixlore.dev>
In-Reply-To: <571323.rc4207730733@nixpkgs.nixlore.dev>
References: <571323@nixpkgs.nixlore.dev> <571323.rc4207730733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571323#discussion_r4207952307
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
> @@ -60,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ./respect-xml-catalog-files-var.patch
>      ./specify-localedir.patch
>  
> -    ./gettext-0.25.patch

No. This issue was introduced in https://github.com/firewalld/firewalld/commit/1b7806557b2db13cdd1d7d3392ef78ba0b1b8c8b, and no new changes have been made to `configure.ac` since then.
