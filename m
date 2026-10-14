From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Wed, 14 Oct 2026 23:19:21 +0000
Message-ID: <572291.rc4277309529@nixpkgs.nixlore.dev>
In-Reply-To: <572291.rc4272347400@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.rc4272347400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4277309529
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bigloo/package.nix b/pkgs/by-name/bi/bigloo/package.nix
> @@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2Plus;
>      platforms = lib.platforms.unix;
>      maintainers = with lib.maintainers; [ thoughtpolice ];
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64; # segfault during build
> +    broken = stdenv.hostPlatform.isDarwin; # segfault during build

I'll make it a separate first commit.
