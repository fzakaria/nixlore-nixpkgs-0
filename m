From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firewalld: fix filenames under share/locale/*/LC_MESSAGES, enable parallel building
Date: Wed, 07 Oct 2026 13:51:40 +0000
Message-ID: <571323.rc4207730733@nixpkgs.nixlore.dev>
In-Reply-To: <571323.patch.0188d5ebada3@nixpkgs.nixlore.dev>
References: <571323@nixpkgs.nixlore.dev> <571323.patch.0188d5ebada3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571323#discussion_r4207730733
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

What issue does this fix?  Please elaborate.
