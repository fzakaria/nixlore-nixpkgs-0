From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ycmd: unstable-2023-11-06 -> unstable-2025-06-16
Date: Mon, 04 Aug 2025 21:23:05 +0000
Message-ID: <430772.rc2252605794@nixpkgs.nixlore.dev>
In-Reply-To: <430772.rc2251711192@nixpkgs.nixlore.dev>
References: <430772@nixpkgs.nixlore.dev> <430772.rc2251711192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430772#discussion_r2252605794
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
> @@ -21,15 +21,15 @@
>  
>  stdenv.mkDerivation {
>    pname = "ycmd";
> -  version = "unstable-2023-11-06";
> +  version = "unstable-2025-06-16";
>    disabled = !python3.isPy3k;

Heh, yeah...  I cannot recall the last time I was forced to use Python2 x-)

I'll get that deleted, commits squashed, and a force push _soon™_
