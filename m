From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keifu: use system oniguruma and use vendored libgit2
Date: Tue, 24 Nov 2026 02:43:35 +0000
Message-ID: <589694.rc4674866456@nixpkgs.nixlore.dev>
In-Reply-To: <589694.patch.d7a6a2f56e81@nixpkgs.nixlore.dev>
References: <589694@nixpkgs.nixlore.dev> <589694.patch.d7a6a2f56e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589694#discussion_r4674866456
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keifu/package.nix b/pkgs/by-name/ke/keifu/package.nix
> @@ -33,16 +33,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      openssl
>      zlib
> +    oniguruma
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
>  
>    env = {
>      OPENSSL_NO_VENDOR = true;

can you remove this too?
