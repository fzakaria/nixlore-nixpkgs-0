From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sun, 28 Dec 2025 11:03:51 +0000
Message-ID: <474601.rc2649630989@nixpkgs.nixlore.dev>
In-Reply-To: <474601.rc2649589478@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev> <474601.rc2649589478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#discussion_r2649630989
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
> @@ -326,7 +322,7 @@ stdenv.mkDerivation (finalAttrs: {
>        lib.licenses.gpl2Plus
>        lib.licenses.lgpl21Plus
>      ];
> -    mainProgram = "mpv";
> +    mainProgram = finalAttrs.pname;

I will change it back. I used this in some other packages, but aren't sure what's better.
