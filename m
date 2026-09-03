From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Thu, 03 Sep 2026 08:43:41 +0000
Message-ID: <555141.rc3922711582@nixpkgs.nixlore.dev>
In-Reply-To: <555141.rc3922470938@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.rc3922470938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3922711582
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/service.nix b/pkgs/by-name/op/opengist/service.nix
> @@ -0,0 +1,79 @@
> +# Non-module dependencies (`importApply`)
> +{ pkgs }:

Don't I need pkgs for  `package = mkPackageOption pkgs "opengist" { };
` ?

Or is it like mkEnableOption and I just don't need it?
