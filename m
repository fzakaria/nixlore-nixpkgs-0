From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: support MinGW build
Date: Mon, 28 Jul 2025 06:06:13 +0000
Message-ID: <428980.rc2234800678@nixpkgs.nixlore.dev>
In-Reply-To: <428980.patch.280a1a0fc208@nixpkgs.nixlore.dev>
References: <428980@nixpkgs.nixlore.dev> <428980.patch.280a1a0fc208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428980#discussion_r2234800678
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -30,58 +36,82 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    buildInputs = [
> -    notcurses
> +  ]

The empty list is redundant.
