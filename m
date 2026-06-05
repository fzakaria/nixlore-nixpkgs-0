From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 15:43:19 +0000
Message-ID: <528448.rc3363737318@nixpkgs.nixlore.dev>
In-Reply-To: <528448.r4437565110@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.r4437565110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3363737318
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -86,6 +86,11 @@
>      "ftp://ftp.funet.fi/pub/mirrors/ftp.gnu.org/gnu/"
>    ];
>  
> +  # GNU Alpha releases
> +  gnuAlpha = [

more gnu alpha mirrors are listed here: https://www.gnu.org/prep/ftp.html

Presumably, we should add some.
