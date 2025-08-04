From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utterly-nord-plasma: migrate to by-name
Date: Mon, 04 Aug 2025 18:42:00 +0000
Message-ID: <430971.rc2252309630@nixpkgs.nixlore.dev>
In-Reply-To: <430971.patch.80b37887c2af@nixpkgs.nixlore.dev>
References: <430971@nixpkgs.nixlore.dev> <430971.patch.80b37887c2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430971#discussion_r2252309630
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/utterly-nord-plasma/package.nix b/pkgs/by-name/ut/utterly-nord-plasma/package.nix
> @@ -2,11 +2,7 @@
> [...]
> -  kdeclarative,
> -  kirigami,
> -  plasma-framework,
> -  plasma-workspace,
> +  kdePackages,
>  }:
>  
>  stdenv.mkDerivation rec {

Is the rec still used?
