From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linphonePackages.bctoolbox: swap `openssl` for `bc-mbedtls`
Date: Wed, 15 Oct 2025 19:15:20 +0000
Message-ID: <452342.rc2433680987@nixpkgs.nixlore.dev>
In-Reply-To: <452342.patch.6287acfde9bc@nixpkgs.nixlore.dev>
References: <452342@nixpkgs.nixlore.dev> <452342.patch.6287acfde9bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452342#discussion_r2433680987
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    perl
> +    python3
> +  ];
> +
> +  strictDeps = true;
> +
> +  postPatch = ''
> +    rm -rf tests

It would be good to put a comment with explanation why this is necessary.
