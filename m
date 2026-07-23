From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-enter: set pname and version
Date: Thu, 23 Jul 2026 14:07:00 +0000
Message-ID: <541927.rc3638741392@nixpkgs.nixlore.dev>
In-Reply-To: <541927.patch.27ffce9d5739@nixpkgs.nixlore.dev>
References: <541927@nixpkgs.nixlore.dev> <541927.patch.27ffce9d5739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541927#discussion_r3638741392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-enter/package.nix b/pkgs/by-name/ni/nixos-enter/package.nix
> @@ -6,7 +6,8 @@
>    util-linuxMinimal,
>  }:
>  replaceVarsWith {
> -  name = "nixos-enter";
> +  pname = "nixos-enter";

see https://github.com/NixOS/nixpkgs/pull/541953/files#r3638733920
