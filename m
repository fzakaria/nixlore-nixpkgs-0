From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Thu, 30 Jul 2026 21:54:02 +0000
Message-ID: <467398.rc3686505452@nixpkgs.nixlore.dev>
In-Reply-To: <467398.patch.f0463bb00886@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev> <467398.patch.f0463bb00886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#discussion_r3686505452
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox/default.nix b/nixos/modules/programs/firefox/default.nix
> @@ -0,0 +1,194 @@
> [...]
> +{
> +  imports = [
> +    (import ./firefox.nix mkFirefoxBaseModule)
> +    (import ./librewolf.nix mkFirefoxBaseModule)
> +  ];
> +
> +  meta.maintainers = with lib.maintainers; [
> +    danth

As of c27a1c00a6a4698f168cc06c749f2091a3b5f77e I am no longer a maintainer for this.
