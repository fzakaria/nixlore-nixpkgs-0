From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] muse-sounds-manager: 1.1.0.587 -> 2.0.4.872
Date: Sat, 16 Aug 2025 17:51:00 +0000
Message-ID: <431527.rc2280525422@nixpkgs.nixlore.dev>
In-Reply-To: <431527.rc2280511521@nixpkgs.nixlore.dev>
References: <431527@nixpkgs.nixlore.dev> <431527.rc2280511521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431527#discussion_r2280525422
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -14,33 +13,36 @@
> [...]
> -    dpkg
>    ];
>  
>    buildInputs = [
>      fontconfig
>      stdenv.cc.cc
>      zlib
> +    makeWrapper

Thank you for the review. The suggestion has been applied.
