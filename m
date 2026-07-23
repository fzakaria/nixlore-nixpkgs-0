From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: set pname and version
Date: Thu, 23 Jul 2026 14:05:59 +0000
Message-ID: <541953.rc3638733920@nixpkgs.nixlore.dev>
In-Reply-To: <541953.patch.15f04744d9d1@nixpkgs.nixlore.dev>
References: <541953@nixpkgs.nixlore.dev> <541953.patch.15f04744d9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541953#discussion_r3638733920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-container/package.nix b/pkgs/by-name/ni/nixos-container/package.nix
> @@ -8,9 +8,11 @@
>    stateDirectory ? "/var/lib/nixos-containers",
>    nixosTests,
>    path,
> +  lib,
>  }:
>  replaceVarsWith {
> -  name = "nixos-container";
> +  pname = "nixos-container";

Withouy name this breaks the derivation name and it falls back to src
