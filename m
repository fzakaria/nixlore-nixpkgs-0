From: "0xErwin1" <0xErwin1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartero: 0.2.2 -> 0.2.4
Date: Wed, 26 Nov 2025 17:27:22 +0000
Message-ID: <434071.rc2565889363@nixpkgs.nixlore.dev>
In-Reply-To: <434071.rc2348259236@nixpkgs.nixlore.dev>
References: <434071@nixpkgs.nixlore.dev> <434071.rc2348259236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434071#discussion_r2565889363
X-GitHub-Login: 0xErwin1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cartero/package.nix b/pkgs/by-name/ca/cartero/package.nix
> @@ -42,15 +48,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      gtksourceview5
>      openssl
> +    pango
> +    libadwaita
>    ];
>  
> +  postPatch = ''
> +    patchShebangs build-aux/gen-version.py

Sorry, I thought it had been applied. It's ready.
