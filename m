From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SML/NJ 2026.1
Date: Sun, 19 Jul 2026 18:41:26 +0000
Message-ID: <514732.rc3611131530@nixpkgs.nixlore.dev>
In-Reply-To: <514732.rc3284124585@nixpkgs.nixlore.dev>
References: <514732@nixpkgs.nixlore.dev> <514732.rc3284124585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514732#discussion_r3611131530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/llvm.nix b/pkgs/development/compilers/smlnj/llvm.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +let
> +  targets =
> +    lib.optional stdenv.targetPlatform.isx86_64 "X86"
> +    ++ lib.optional stdenv.targetPlatform.isAarch64 "AArch64";
> +in
> +stdenv.mkDerivation {
> +  pname = "smlnj-llvm-21.1";

I wouldn't go so much about the repo name but more about the software name. We have the same version in version, too, right?
