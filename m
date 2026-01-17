From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geojson: use finalAttrs
Date: Sat, 17 Jan 2026 14:19:40 +0000
Message-ID: <480720.rc2701177971@nixpkgs.nixlore.dev>
In-Reply-To: <480720.rc2699731896@nixpkgs.nixlore.dev>
References: <480720@nixpkgs.nixlore.dev> <480720.rc2699731896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480720#discussion_r2701177971
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
> @@ -2,22 +2,25 @@
> [...]
>      owner = "jazzband";
>      repo = "geojson";
> -    tag = version;
> +    tag = finalAttrs.version;
>      hash = "sha256-0p8FW9alcWCSdi66wanS/F9IgO714WIRQIXvg3f9op8=";
>    };
>  
> +  disabled = pythonAtLeast "3.14";

Already done in https://github.com/NixOS/nixpkgs/pull/480336.
This PR is just a cleanup now.
