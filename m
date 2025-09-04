From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] affine: update build scrpit to sync format with yarn-berry.fetchYarnBerryDeps
Date: Thu, 04 Sep 2025 15:32:28 +0000
Message-ID: <438960.rc2322569898@nixpkgs.nixlore.dev>
In-Reply-To: <438960.rc2322099577@nixpkgs.nixlore.dev>
References: <438960@nixpkgs.nixlore.dev> <438960.rc2322099577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438960#discussion_r2322569898
X-GitHub-Login: xiaoxiangmoe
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

@SuperSandro2000 This will keep `yarnOfflineCache` having same content with `berry.fetchYarnBerryDeps` for future compability.
