From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Sat, 13 Sep 2025 15:06:13 +0000
Message-ID: <439314.rc2346783725@nixpkgs.nixlore.dev>
In-Reply-To: <439314.rc2346512091@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev> <439314.rc2346512091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#discussion_r2346783725
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
> @@ -193,6 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "--disable-multilib"
>      "--disable-nls"
>      "--disable-shared"
> +    "--enable-default-pie"

I was thinking unconditionally supporting it is best as an eventual goal - it seems like ng has a lot less conditionals in general.
