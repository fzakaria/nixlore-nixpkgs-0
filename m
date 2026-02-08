From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: split man, doc & dev outputs
Date: Sun, 08 Feb 2026 15:40:23 +0000
Message-ID: <488335.rc2779409963@nixpkgs.nixlore.dev>
In-Reply-To: <488335.rc2779282513@nixpkgs.nixlore.dev>
References: <488335@nixpkgs.nixlore.dev> <488335.rc2779282513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488335#discussion_r2779409963
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sudo/package.nix b/pkgs/by-name/su/sudo/package.nix
> @@ -54,6 +54,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "out"
> +    "man"
> +    "doc"
> +    "dev"
> +  ];
> +  # The default stdenv ./configure flags from some reason cause the upstream's
> +  # Makefile to `mkdir /var/db`, which fails in the sandbox. Since we split
> +  # only trivial outputs - a single header and documentaiton, we can safely set

Thanks for the typo corrections :).
