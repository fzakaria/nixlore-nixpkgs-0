From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.jellyseerr: init
Date: Mon, 18 Aug 2025 07:04:47 +0000
Message-ID: <434558.rc2281478591@nixpkgs.nixlore.dev>
In-Reply-To: <434558.rc2281202388@nixpkgs.nixlore.dev>
References: <434558@nixpkgs.nixlore.dev> <434558.rc2281202388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434558#discussion_r2281478591
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jellyseerr.nix b/nixos/tests/jellyseerr.nix
> @@ -0,0 +1,18 @@
> [...]
> +{
> +  name = "jellyseerr";
> +  meta.maintainers = with lib.maintainers; [ matteopacini ];
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      services.jellyseerr.enable = true;

The purpose of this PR is to implement a basic smoke test for the service, I think it can be refined in subsequent PRs.
