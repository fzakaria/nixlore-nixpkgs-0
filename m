From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.147.0 -> 1.160.0
Date: Mon, 24 Aug 2026 05:38:06 +0000
Message-ID: <546434.rc3840934809@nixpkgs.nixlore.dev>
In-Reply-To: <546434.rc3840534156@nixpkgs.nixlore.dev>
References: <546434@nixpkgs.nixlore.dev> <546434.rc3840534156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546434#discussion_r3840934809
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
> @@ -24,15 +22,16 @@
> [...]
>    pythonEnv = python3.withPackages (ps: [ ps.psutil ]);
>    circt-llvm = callPackage ./circt-llvm.nix { };
> +  circt-sv-lang = callPackage ./sv-lang.nix { };
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "circt";
> -  version = "1.147.0";
> +  version = "1.156.0";

Updated the package to 1.157.0
