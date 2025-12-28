From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Sun, 28 Dec 2025 18:16:22 +0000
Message-ID: <473065.rc2649849778@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2646866107@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2646866107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2649849778
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blst/package.nix b/pkgs/by-name/bl/blst/package.nix
> @@ -44,17 +44,17 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/lib/pkgconfig
>      cat <<EOF > $out/lib/pkgconfig/libblst.pc
>      prefix=$out
> -    exec_prefix=''\\''${prefix}
> -    libdir=''\\''${exec_prefix}/lib
> -    includedir=''\\''${prefix}/include
> +    exec_prefix=\''${prefix}

leave with the change, it's correct
