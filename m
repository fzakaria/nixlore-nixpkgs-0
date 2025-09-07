From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] affine: update build scrpit to sync format with yarn-berry.fetchYarnBerryDeps
Date: Sun, 07 Sep 2025 20:34:20 +0000
Message-ID: <438960.rc2328835245@nixpkgs.nixlore.dev>
In-Reply-To: <438960.rc2322099577@nixpkgs.nixlore.dev>
References: <438960@nixpkgs.nixlore.dev> <438960.rc2322099577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438960#discussion_r2328835245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -63,13 +75,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            "mips64el"
> +            "powerpc64le"
> +            "ppc64"
> +            "riscv64"
> +            "s390"
> +            "s390x"
> +            "wasm32"
> +            "x64"

My main concern is that it will be slightly bigger because we download more variants of binaries. We probably onlx need aarch and x86 linux and darwin but only a minor thing to think about.
