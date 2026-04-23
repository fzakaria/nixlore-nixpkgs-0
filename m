From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: fix build with gcc15
Date: Thu, 23 Apr 2026 10:55:54 +0000
Message-ID: <510807.rc3130245289@nixpkgs.nixlore.dev>
In-Reply-To: <510807.patch.14d96abb46f2@nixpkgs.nixlore.dev>
References: <510807@nixpkgs.nixlore.dev> <510807.patch.14d96abb46f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510807#discussion_r3130245289
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
> @@ -20,6 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://gitlab.com/lely_industries/lely-core/-/commit/6ed995fa86d828957b636a11470f150830d877ec.patch";
> +      hash = "sha256-Q4Sza0hs0EE4EZ0nbYAs+/qO2uWKGveZ0+Tgx8xvmEs=";
> +    })
> +  ];
> +

Just for completeness sake, I'd like to avoid this patch alone;
we've opened a question to @jseldent on gitlab and will be waiting for a response until this becomes urgent.
