From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Mon, 06 Apr 2026 16:34:34 +0000
Message-ID: <504272.rc3040480281@nixpkgs.nixlore.dev>
In-Reply-To: <504272.patch.8cbf3ebedf70@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.patch.8cbf3ebedf70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3040480281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/telemt.nix b/nixos/modules/services/networking/telemt.nix
> @@ -0,0 +1,215 @@
> [...]
> +      package = lib.mkPackageOption pkgs "telemt" { };
> +
> +      settings = lib.mkOption {
> +        type = lib.types.submodule {
> +          freeformType = configFormat.type;
> +        };
> +        default = { };
> +        example = {

This example is very long, please shorten it a bit.
