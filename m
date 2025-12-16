From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Tue, 16 Dec 2025 19:06:12 +0000
Message-ID: <471062.rc2624421124@nixpkgs.nixlore.dev>
In-Reply-To: <471062.patch.b35c185fd2ee@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.patch.b35c185fd2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2624421124
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -134,17 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # https://github.com/YosysHQ/yosys/pull/5182
> -    (fetchpatch2 {
> -      name = "treat-zero-width-constant-as-zero.patch";
> -      url = "https://github.com/YosysHQ/yosys/commit/478b6a2b3fbab0fd4097b841914cbe8bb9f67268.patch";
> -      hash = "sha256-KeLoZfkXMk2KIPN9XBQdqWqohywQONlWUIvrGwgphKs=";
> -    })
> -    ./plugin-search-dirs.patch
> -    ./fix-clang-build.patch

- The `plugin-search-dirs.patch` is still necessary
- You should remove the `fix-clang-build.patch` file since the change is included in the release
