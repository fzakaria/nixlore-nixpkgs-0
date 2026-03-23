From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qtile: enable (most) tests
Date: Mon, 23 Mar 2026 15:12:45 +0000
Message-ID: <502350.rc2975697320@nixpkgs.nixlore.dev>
In-Reply-To: <502350.patch.8a98cf6627f1@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev> <502350.patch.8a98cf6627f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350#discussion_r2975697320
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -105,7 +119,71 @@ buildPythonPackage (finalAttrs: {
> [...]
> +
> +    # xcffib.ConnectionException
> +    "test_urgent_hook_fire"
> +
> +    # require svg support for gdk-pixbuf
> +    "test_get_cairo_surface"
> +    "TestImg"
> +    "test_images_good"

I'm surprised we don't have svg support in gdk-pixbuf.
