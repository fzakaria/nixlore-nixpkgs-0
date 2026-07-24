From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-build-vms: set pname and version
Date: Fri, 24 Jul 2026 16:02:18 +0000
Message-ID: <541955.rc3646632765@nixpkgs.nixlore.dev>
In-Reply-To: <541955.rc3638743388@nixpkgs.nixlore.dev>
References: <541955@nixpkgs.nixlore.dev> <541955.rc3638743388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541955#discussion_r3646632765
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-build-vms/package.nix b/pkgs/by-name/ni/nixos-build-vms/package.nix
> @@ -2,9 +2,11 @@
>    replaceVarsWith,
>    runtimeShell,
>    installShellFiles,
> +  lib,
>  }:
>  replaceVarsWith {
> -  name = "nixos-build-vms";
> +  pname = "nixos-build-vms";

Should be fixed now that #545009 was merged.
