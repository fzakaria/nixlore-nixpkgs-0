From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: add darwin support
Date: Thu, 22 Oct 2026 07:39:21 +0000
Message-ID: <577194.rc4345714317@nixpkgs.nixlore.dev>
In-Reply-To: <577194@nixpkgs.nixlore.dev>
References: <577194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577194#discussion_r4345714317
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
> @@ -40,9 +40,54 @@ let
> [...]
> +        "-lgdk-3"
> +        "-lgdk_pixbuf-2.0"
> +        "-lglib-2.0"
> +        "-lgtk-3"
> +        "-lpango-1.0"
> +        "-lharfbuzz"
> +        "-lharfbuzz-gobject"
> +      ]

This claims to add darwin support but adds all of these new flags? Were they defaulted before? Confused
