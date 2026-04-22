From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vinyl-cache_9: init at 9.0.0
Date: Wed, 22 Apr 2026 13:42:08 +0000
Message-ID: <510889.rc3124367277@nixpkgs.nixlore.dev>
In-Reply-To: <510889.patch.d7de32990ced@nixpkgs.nixlore.dev>
References: <510889@nixpkgs.nixlore.dev> <510889.patch.d7de32990ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510889#discussion_r3124367277
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vinyl-cache.nix b/nixos/tests/vinyl-cache.nix
> @@ -0,0 +1,118 @@
> +{ pkgs, package, ... }:
> +let
> +  testPath = pkgs.hello;
> +in
> +{
> +  name = "vinyl";
> +  meta = {
> +    maintainers = [ ];

Do we want to maintain the module and tests as well to the package?
