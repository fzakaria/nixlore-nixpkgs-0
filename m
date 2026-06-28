From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Sun, 28 Jun 2026 12:24:33 +0000
Message-ID: <524195.rc3487861538@nixpkgs.nixlore.dev>
In-Reply-To: <524195.patch.d8dbd33a5ef0@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.patch.d8dbd33a5ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3487861538
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  xxhash,
> +  zlib,
> +  zstd,
> +  docker-sbx,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

Replace `stdenv` with `stdenvNoCC`
