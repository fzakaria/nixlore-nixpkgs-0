From: "MacaylaMarvelous81" <MacaylaMarvelous81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libloot: 0.25.5 -> 0.29.6; limo: unbreak with newer libloot
Date: Sun, 25 Oct 2026 19:50:36 +0000
Message-ID: <575387.rc4372171156@nixpkgs.nixlore.dev>
In-Reply-To: <575387.patch.ed0542993fc7@nixpkgs.nixlore.dev>
References: <575387@nixpkgs.nixlore.dev> <575387.patch.ed0542993fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575387#discussion_r4372171156
X-GitHub-Login: MacaylaMarvelous81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
> @@ -34,6 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +    # https://github.com/limo-app/limo/issues/190
> +    # https://github.com/limo-app/limo/pull/191
> +    ./libloot-compat.patch
> +
>      # fix build on gcc16
>      ./fix-gcc16.patch
>    ];

Shouldn't this patch apply even if `withUnrar = true`?
