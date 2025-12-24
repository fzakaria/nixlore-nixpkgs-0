From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrgb: bump mbedtls, build with Qt 6
Date: Wed, 24 Dec 2025 04:12:21 +0000
Message-ID: <450962.rc2644746266@nixpkgs.nixlore.dev>
In-Reply-To: <450962.patch.82c85ef8536e@nixpkgs.nixlore.dev>
References: <450962@nixpkgs.nixlore.dev> <450962.patch.82c85ef8536e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450962#discussion_r2644746266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb-plugin-effects/package.nix b/pkgs/by-name/op/openrgb-plugin-effects/package.nix
> @@ -2,11 +2,12 @@
> [...]
>    stdenv,
>    fetchFromGitLab,
> -  libsForQt5,
>    openrgb,
>    glib,
>    openal,
>    pkg-config,
> +  kdePackages,

kdePackages is not meant to be used as a proxy for qt6Packages, search.nixos.org just does not display such aliases properly.
