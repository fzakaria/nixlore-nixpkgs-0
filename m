From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Sun, 15 Mar 2026 12:27:28 +0000
Message-ID: <463720.rc2936677769@nixpkgs.nixlore.dev>
In-Reply-To: <463720.rc2936504150@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev> <463720.rc2936504150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#discussion_r2936677769
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
> @@ -47,6 +47,7 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
>        "SYSROOT_LIB:=$SYSROOT_LIB"
>        "SYSROOT_INC:=$SYSROOT_INC"
>        "SYSROOT_SHARE:=$SYSROOT_SHARE"
> +      "TARGET_TRIPLE:=${stdenvNoLibc.system}"

Sure, I can split it into two commits
