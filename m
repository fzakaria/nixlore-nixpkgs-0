From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: set pname and version
Date: Thu, 23 Jul 2026 14:06:50 +0000
Message-ID: <541933.rc3638740178@nixpkgs.nixlore.dev>
In-Reply-To: <541933.patch.1c34bdfe4cc2@nixpkgs.nixlore.dev>
References: <541933@nixpkgs.nixlore.dev> <541933.patch.1c34bdfe4cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541933#discussion_r3638740178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-install/package.nix b/pkgs/by-name/ni/nixos-install/package.nix
> @@ -9,7 +9,9 @@
>    nixosTests,
>  }:
>  replaceVarsWith {
> -  name = "nixos-install";
> +  pname = "nixos-install";

see https://github.com/NixOS/nixpkgs/pull/541953/files#r3638733920
