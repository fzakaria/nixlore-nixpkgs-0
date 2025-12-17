From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Wed, 17 Dec 2025 08:32:51 +0000
Message-ID: <471062.rc2626080001@nixpkgs.nixlore.dev>
In-Reply-To: <471062.rc2624411039@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.rc2624411039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2626080001
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -134,17 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      name = "treat-zero-width-constant-as-zero.patch";
> -      url = "https://github.com/YosysHQ/yosys/commit/478b6a2b3fbab0fd4097b841914cbe8bb9f67268.patch";
> -      hash = "sha256-KeLoZfkXMk2KIPN9XBQdqWqohywQONlWUIvrGwgphKs=";
> -    })
> -    ./plugin-search-dirs.patch
> -    ./fix-clang-build.patch
> +  buildInputs = [
> +    pkgs.python3.pkgs.pybind11

Done.
