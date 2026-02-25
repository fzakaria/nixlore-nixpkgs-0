From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr, trellis: update to fix Boost 1.87+ compatibility
Date: Wed, 25 Feb 2026 23:57:15 +0000
Message-ID: <493397.rc2856102498@nixpkgs.nixlore.dev>
In-Reply-To: <493397.rc2856012733@nixpkgs.nixlore.dev>
References: <493397@nixpkgs.nixlore.dev> <493397.rc2856012733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493397#discussion_r2856102498
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
> @@ -23,7 +23,7 @@ let
>    };
>  
>    pname = "nextpnr";
> -  version = "0.9";
> +  version = "0.9-unstable-2025-01-23";

> If anything if we go the unstable route why not go all the way. A > year old commit doesn't make much sense in that case.

Actually, the commit is from 2026-02-08. I changed the patch and commit message to reflect this.
