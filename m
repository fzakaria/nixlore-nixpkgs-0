From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flightgear: flightgear: 2024.1.5 -> 2024.1.6-rc1; modernization
Date: Wed, 20 May 2026 01:43:11 +0000
Message-ID: <522052.rc3270752863@nixpkgs.nixlore.dev>
In-Reply-To: <522052.patch.e054533024ca@nixpkgs.nixlore.dev>
References: <522052@nixpkgs.nixlore.dev> <522052.patch.e054533024ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522052#discussion_r3270752863
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
> @@ -84,13 +83,14 @@ stdenv.mkDerivation {
> [...]
> +    changelog = "https://gitlab.com/flightgear/openscenegraph/-/commits/release/2024-build";
>      maintainers = with lib.maintainers; [
>        aanderse
>        raskin
>      ];
>      platforms = with lib.platforms; linux ++ darwin;
> -    license = "OpenSceneGraph Public License - free LGPL-based license";
> +    license = lib.licenses.lgpl21Only;

should we match license of pkgs.openscenegraphg ?
