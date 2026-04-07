From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20
Date: Tue, 07 Apr 2026 01:08:00 +0000
Message-ID: <507234.rc3042392601@nixpkgs.nixlore.dev>
In-Reply-To: <507234.rc3039960532@nixpkgs.nixlore.dev>
References: <507234@nixpkgs.nixlore.dev> <507234.rc3039960532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507234#discussion_r3042392601
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
>        extraPrefix = "externals/assimp/";
>        hash = "sha256-rk0EFmgeZVwvx3NJOOob5Jwj9/J+eOtuAzfwp88o+J4=";
>      })
> +    ./fix-mmd-cstdint.patch

It's a custom patch. There are multiple upstream fixes but this isn't included yet. Will do a PR.
