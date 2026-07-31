From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Fri, 31 Jul 2026 18:24:33 +0000
Message-ID: <467398.rc3692524965@nixpkgs.nixlore.dev>
In-Reply-To: <467398.rc3686505452@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev> <467398.rc3686505452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#discussion_r3692524965
X-GitHub-Login: mBornand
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

Sorry missed this one in a previous rebase, fixed.
