From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-graphics-compiler: 2.40.13 -> 2.41.15, intel-compute-runtime: 26.31.39395.13 -> 26.35.39758.17
Date: Sat, 24 Oct 2026 18:24:47 +0000
Message-ID: <575234.rc4368055113@nixpkgs.nixlore.dev>
In-Reply-To: <575234.patch.920cdc805f2b@nixpkgs.nixlore.dev>
References: <575234@nixpkgs.nixlore.dev> <575234.patch.920cdc805f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575234#discussion_r4368055113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
> @@ -15,11 +15,11 @@
> [...]
>  let
> -  llvmVersion = "17.0.6";
> +  llvmVersion = "22.1.8";
>  in
>  stdenv.mkDerivation rec {
>    pname = "intel-graphics-compiler";
> -  version = "2.40.13";
> +  version = "2.41.15";

This is the latest release https://github.com/intel/intel-graphics-compiler/releases and we want to use that to have the best compatibility in the ecosystem
