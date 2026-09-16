From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmlsec: 1.3.7 -> 1.3.12, cleanup
Date: Wed, 16 Sep 2026 14:47:56 +0000
Message-ID: <560583.rc4027361814@nixpkgs.nixlore.dev>
In-Reply-To: <560583.rc4025787702@nixpkgs.nixlore.dev>
References: <560583@nixpkgs.nixlore.dev> <560583.rc4025787702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560583#discussion_r4027361814
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlsec/package.nix b/pkgs/by-name/xm/xmlsec/package.nix
> @@ -1,12 +1,10 @@
> [...]
>    stdenv,
>    fetchurl,
> -  fetchpatch,
>    libxml2,
>    gnutls,
>    libxslt,
>    pkg-config,
> -  libgcrypt,

libreoffice built fine
