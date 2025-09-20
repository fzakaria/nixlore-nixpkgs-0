From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Sat, 20 Sep 2025 18:29:07 +0000
Message-ID: <435914.rc2365753797@nixpkgs.nixlore.dev>
In-Reply-To: <435914.rc2365751867@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev> <435914.rc2365751867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#discussion_r2365753797
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/nghttp2/package.nix b/pkgs/by-name/ng/nghttp2/package.nix
> @@ -68,15 +67,14 @@ stdenv.mkDerivation rec {
>        c-aresMinimal
>        libev
>        zlib
> +      openssl
>      ]
> -    ++ lib.optionals (enableApp && !enableHttp3) [ openssl ]

We still do, you need to expand the diff to see it
