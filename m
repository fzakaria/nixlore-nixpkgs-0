From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Sat, 13 Sep 2025 15:11:27 +0000
Message-ID: <439314.rc2346785932@nixpkgs.nixlore.dev>
In-Reply-To: <439314.rc2346512091@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev> <439314.rc2346512091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#discussion_r2346785932
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
> @@ -193,6 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "--disable-multilib"
>      "--disable-nls"
>      "--disable-shared"
> +    "--enable-default-pie"

GCC NG is already several years behind on changes and will need a careful sync before becoming default anyway, so I don't think it's a big deal what we do here.
