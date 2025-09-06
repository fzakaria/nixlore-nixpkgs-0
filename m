From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 17:33:05 +0000
Message-ID: <440273.rc2328007116@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2326730134@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2326730134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328007116
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
> @@ -72,7 +72,7 @@ stdenv.mkDerivation (
>        "dev"
>      ];
>  
> -    sourceRoot = lib.optional (lib.versionAtLeast release_version "13") "${finalAttrs.src.name}/lldb";
> +    sourceRoot = [ "${finalAttrs.src.name}/lldb" ];

Yeah, rebuilds again. Do you want me to add a comment?
