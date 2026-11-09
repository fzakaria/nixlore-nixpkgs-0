From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: various cleanups
Date: Mon, 09 Nov 2026 20:31:51 +0000
Message-ID: <574925.rc4517643020@nixpkgs.nixlore.dev>
In-Reply-To: <574925.rc4517619332@nixpkgs.nixlore.dev>
References: <574925@nixpkgs.nixlore.dev> <574925.rc4517619332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574925#discussion_r4517643020
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -87,30 +76,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      theoparis
> +      whispersofthedawn
> +    ];
> +    pkgConfigModules = [
> +      "aws-lc"
> +      "libcrypto"
> +      "libssl"
> +      "openssl"

that was not true at the time this pr was written; then, it did provide the ones i wrote. see https://github.com/NixOS/nixpkgs/pull/581545 for the switch to the -awslc versions, and the version of this file that's on master (and `staging` has yet-more improvements).
