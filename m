From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Sat, 13 Sep 2025 12:15:25 +0000
Message-ID: <439314.rc2346512091@nixpkgs.nixlore.dev>
In-Reply-To: <439314.patch.ccc56d1a79ff@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev> <439314.patch.ccc56d1a79ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#discussion_r2346512091
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
> @@ -193,6 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "--disable-multilib"
>      "--disable-nls"
>      "--disable-shared"
> +    "--enable-default-pie"

Is it right to do this unconditionally here? Isn't the idea for GCC ng to take over at some point?
