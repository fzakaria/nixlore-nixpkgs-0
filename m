From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20
Date: Tue, 07 Apr 2026 12:04:32 +0000
Message-ID: <507234.rc3044844381@nixpkgs.nixlore.dev>
In-Reply-To: <507234.rc3039960532@nixpkgs.nixlore.dev>
References: <507234@nixpkgs.nixlore.dev> <507234.rc3039960532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507234#discussion_r3044844381
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
>        extraPrefix = "externals/assimp/";
>        hash = "sha256-rk0EFmgeZVwvx3NJOOob5Jwj9/J+eOtuAzfwp88o+J4=";
>      })
> +    ./fix-mmd-cstdint.patch

Let's try bumping to unstable then.
