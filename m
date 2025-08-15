From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Fri, 15 Aug 2025 04:51:54 +0000
Message-ID: <427944.rc2278228391@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.d844a2f11124@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.d844a2f11124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2278228391
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
> @@ -167,48 +171,49 @@ stdenv.mkDerivation (
> [...]
>        "-DCMAKE_INSTALL_LIBDIR=lib"
>        "-DCMAKE_INSTALL_INCLUDEDIR=include"
>        "-DHIPBLASLT_ENABLE_MARKER=Off"
> -      # FIXME what are the implications of hardcoding this?
> -      "-DTensile_CODE_OBJECT_VERSION=V5"
>        "-DTensile_COMPILER=${compiler}"
> -      "-DAMDGPU_TARGETS=${gpuTargets'}"
> +      # "-DAMDGPU_TARGETS=${gpuTargets'}"

Dead code?
