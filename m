From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gparted: add full variant
Date: Sun, 28 Dec 2025 14:46:51 +0000
Message-ID: <474460.rc2649743859@nixpkgs.nixlore.dev>
In-Reply-To: <474460.rc2649484021@nixpkgs.nixlore.dev>
References: <474460@nixpkgs.nixlore.dev> <474460.rc2649484021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474460#discussion_r2649743859
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gparted/package.nix b/pkgs/by-name/gp/gparted/package.nix
> @@ -83,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
>             gnugrep
>             mtools
>             dosfstools
> +           f2fs-tools
>             xhost
>           ]

Good idea, i didn't known that we can override any key given to `mkDerivation`
