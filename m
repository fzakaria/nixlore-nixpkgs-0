From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 5.1.26 -> 5.1.28
Date: Mon, 05 Jan 2026 10:06:42 +0000
Message-ID: <477001.rc2660955671@nixpkgs.nixlore.dev>
In-Reply-To: <477001.patch.29d3475bda24@nixpkgs.nixlore.dev>
References: <477001@nixpkgs.nixlore.dev> <477001.patch.29d3475bda24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477001#discussion_r2660955671
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
> @@ -23,13 +23,13 @@
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "eid-mw";
>    # NOTE: Don't just blindly update to the latest version/tag. Releases are always for a specific OS.
> -  version = "5.1.26";
> +  version = "5.1.27";

This is not a version tagged for linux.
