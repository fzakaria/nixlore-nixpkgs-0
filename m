From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: migrate to by-name
Date: Mon, 11 May 2026 20:06:24 +0000
Message-ID: <517544.rc3221803376@nixpkgs.nixlore.dev>
In-Reply-To: <517544@nixpkgs.nixlore.dev>
References: <517544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517544#discussion_r3221803376
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/diffpdf/default.nix b/pkgs/applications/misc/diffpdf/default.nix
> @@ -3,11 +3,7 @@
> [...]
> -  qttools,
> -  wrapQtAppsHook,
> -  qtbase,
> -  poppler,
> +  libsForQt5,
>  }:
>  
>  stdenv.mkDerivation rec {

finalAttrs?
