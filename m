From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payloadsallthethings: 3.0 -> 4.2 (2025.1), render using mkdocs
Date: Wed, 06 Aug 2025 23:32:42 +0000
Message-ID: <431002.rc2258528067@nixpkgs.nixlore.dev>
In-Reply-To: <431002.rc2252828317@nixpkgs.nixlore.dev>
References: <431002@nixpkgs.nixlore.dev> <431002.rc2252828317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431002#discussion_r2258528067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/payloadsallthethings/package.nix b/pkgs/by-name/pa/payloadsallthethings/package.nix
> @@ -2,32 +2,66 @@
> [...]
> -
> +let
> +  inherit (python3Packages) mkdocs mkdocs-material pymdown-extensions;
> +in
>  stdenvNoCC.mkDerivation {
>    pname = "payloadsallthethings";
> -  version = "3.0-unstable-2024-01-21";
> +  version = "2025.1";

No idea, we'll leave it like this until someone has a better idea 😅
