From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr, trellis: update to fix Boost 1.87+ compatibility
Date: Fri, 27 Feb 2026 00:04:26 +0000
Message-ID: <493397.rc2861883116@nixpkgs.nixlore.dev>
In-Reply-To: <493397.rc2856117028@nixpkgs.nixlore.dev>
References: <493397@nixpkgs.nixlore.dev> <493397.rc2856117028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493397#discussion_r2861883116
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

It shouldn't make a huge difference. Let's merge as is.
Although, keep in mind for next time that backporting a patch is generally preferred in those situations.
