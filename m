From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linphonePackages.bctoolbox: swap `openssl` for `bc-mbedtls`
Date: Wed, 15 Oct 2025 19:16:59 +0000
Message-ID: <452342.rc2433684577@nixpkgs.nixlore.dev>
In-Reply-To: <452342.rc2433680987@nixpkgs.nixlore.dev>
References: <452342@nixpkgs.nixlore.dev> <452342.rc2433680987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452342#discussion_r2433684577
X-GitHub-Login: Naxdy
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

It's not, just a leftover artifact from me messing around some. If it works for you, I'll clean up the PR and undraft it. Thanks for testing! :)
