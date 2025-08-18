From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.jellyseerr: init
Date: Mon, 18 Aug 2025 03:07:55 +0000
Message-ID: <434558.rc2281202388@nixpkgs.nixlore.dev>
In-Reply-To: <434558.patch.bfa2ec47304b@nixpkgs.nixlore.dev>
References: <434558@nixpkgs.nixlore.dev> <434558.patch.bfa2ec47304b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434558#discussion_r2281202388
X-GitHub-Login: ethancedwards8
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

to make the test a bit more robust, maybe change the default port too?
