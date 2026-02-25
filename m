From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr, trellis: update to fix Boost 1.87+ compatibility
Date: Wed, 25 Feb 2026 23:49:14 +0000
Message-ID: <493397.rc2856070299@nixpkgs.nixlore.dev>
In-Reply-To: <493397.rc2856012733@nixpkgs.nixlore.dev>
References: <493397@nixpkgs.nixlore.dev> <493397.rc2856012733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493397#discussion_r2856070299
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

Also I'm running nix-review right now (https://github.com/gonsolo/nixpkgs-review-gha/actions/runs/22418237799), aarch64-darwin and x86_64-linux finished successfully, x86_64-darwin still running, aarch64-linux not run because it lost connection twice, probably because of memory.
