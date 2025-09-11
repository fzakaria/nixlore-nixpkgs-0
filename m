From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycdb: 0.80 -> 0.81
Date: Thu, 11 Sep 2025 15:14:22 +0000
Message-ID: <441186.rc2341378967@nixpkgs.nixlore.dev>
In-Reply-To: <441186.rc2341084412@nixpkgs.nixlore.dev>
References: <441186@nixpkgs.nixlore.dev> <441186.rc2341084412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441186#discussion_r2341378967
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinycdb/package.nix b/pkgs/by-name/ti/tinycdb/package.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      mkdir -p $dev/lib $out/bin
>      mv $out/lib/libcdb.a $dev/lib
> -    rmdir $out/lib
> +    rm --recursive $out/lib

There is a file located at `lib/pkgconfig/libcdb.pc`
