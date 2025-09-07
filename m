From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 17:07:24 +0000
Message-ID: <440273.rc2328767865@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2328621533@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2328621533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328767865
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
> @@ -70,15 +50,6 @@ stdenv.mkDerivation {
>      inherit (branch) rev hash;
>    };
>  
> -  patches = lib.optionals (llvmMajor == "14") [

Rebuilds Mesa, even, though Mesa isn’t a big rebuild these days. But I’ll put it back with a TODO to stick to the aim of only having this PR drop packages, not rebuild any.
