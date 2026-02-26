From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr, trellis: update to fix Boost 1.87+ compatibility
Date: Thu, 26 Feb 2026 00:00:40 +0000
Message-ID: <493397.rc2856117028@nixpkgs.nixlore.dev>
In-Reply-To: <493397.patch.ff95747b956a@nixpkgs.nixlore.dev>
References: <493397@nixpkgs.nixlore.dev> <493397.patch.ff95747b956a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493397#discussion_r2856117028
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
> @@ -23,7 +23,9 @@ let
>    };
>  
>    pname = "nextpnr";
> -  version = "0.9";
> +
> +  # Version 0.9 was patched (c7cfb) for Boost 1.87+ compatibility (boost system)
> +  version = "0.9-unstable-2026-02-08";

Isn't the commit backportable to 0.9?
