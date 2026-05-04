From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix double xprofile sourcing
Date: Mon, 04 May 2026 03:25:26 +0000
Message-ID: <432404.rc3179251384@nixpkgs.nixlore.dev>
In-Reply-To: <432404.rc3178346762@nixpkgs.nixlore.dev>
References: <432404@nixpkgs.nixlore.dev> <432404.rc3178346762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432404#discussion_r3179251384
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/display-managers.nix b/nixos/tests/display-managers.nix
> @@ -0,0 +1,67 @@
> +{ pkgs, ... }:
> +{
> +  name = "display-managers";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ ];

We don't require maintainers for modules/tests afaik, but it's of course encouraged 😄
