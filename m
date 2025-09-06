From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 09:54:42 +0000
Message-ID: <440273.rc2326749011@nixpkgs.nixlore.dev>
In-Reply-To: <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2326749011
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
> @@ -149,7 +142,7 @@ stdenv.mkDerivation (
>      ++ lib.optionals (lib.versionAtLeast release_version "18" && enableManpages) [
>        python3.pkgs.myst-parser
>      ]
> -    ++ lib.optionals (lib.versionAtLeast release_version "14") [
> +    ++ [
>        ninja
>      ];

This also is a bit of a rebuild-avoidance contortion.
