From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: set pname and version
Date: Sat, 25 Jul 2026 06:46:33 +0000
Message-ID: <541953.rc3649670826@nixpkgs.nixlore.dev>
In-Reply-To: <541953.rc3638733920@nixpkgs.nixlore.dev>
References: <541953@nixpkgs.nixlore.dev> <541953.rc3638733920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541953#discussion_r3649670826
X-GitHub-Login: notklea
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

I did, and now it should be fixed now that https://github.com/NixOS/nixpkgs/pull/545009 was merged.
