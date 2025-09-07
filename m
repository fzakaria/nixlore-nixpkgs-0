From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 17:33:45 +0000
Message-ID: <440273.rc2328776520@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2328651027@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2328651027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328776520
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -60,15 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ devExtraCmakeFlags;
>  
> -  prePatch = lib.optionalString (lib.versionOlder release_version "18") ''

Yes. Will fix.
