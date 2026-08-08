From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sat, 08 Aug 2026 21:55:29 +0000
Message-ID: <550592.rc3741750515@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3741750515
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/attica/default.nix b/pkgs/kde/frameworks/attica/default.nix
> @@ -1,4 +1,6 @@
> -{ mkKdeDerivation }:
> +{ mkKdeDerivation, lib }:
>  mkKdeDerivation {
>    pname = "attica";
> +
> +  meta.platforms = lib.platforms.unix;

I would not be fundamentally opposed to just defaulting to this, if there's people that care about Darwin at all.
