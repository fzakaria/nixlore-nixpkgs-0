From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add: nightdiamond cursor
Date: Wed, 24 Sep 2025 03:54:26 +0000
Message-ID: <445590.rc2374063302@nixpkgs.nixlore.dev>
In-Reply-To: <445590.r3260731708@nixpkgs.nixlore.dev>
References: <445590@nixpkgs.nixlore.dev> <445590.r3260731708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445590#discussion_r2374063302
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nightdiamond-cursors/default.nix b/pkgs/data/icons/nightdiamond-cursors/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "nightdiamond-cursors";
> +  version = "1.0.0";

don't make up versions, use `0-unstable-YYYY-MM-DD` format (`0-unstable-2025-09-23` in your case)
