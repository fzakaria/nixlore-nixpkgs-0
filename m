From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: pin nodejs version to nodejs_22
Date: Sun, 04 Jan 2026 21:08:34 +0000
Message-ID: <476786.rc2659929476@nixpkgs.nixlore.dev>
In-Reply-To: <476786.patch.413af61a0a10@nixpkgs.nixlore.dev>
References: <476786@nixpkgs.nixlore.dev> <476786.patch.413af61a0a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476786#discussion_r2659929476
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
> @@ -18,6 +19,8 @@ buildNpmPackage rec {
>    pname = "super-productivity";
>    version = "16.7.3";
>  
> +  nodejs = nodejs_22;

can we move this up to the let/in section above so that all our overrides are grouped?
