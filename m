From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qtile: enable (most) tests
Date: Mon, 23 Mar 2026 16:47:08 +0000
Message-ID: <502350.rc2976264520@nixpkgs.nixlore.dev>
In-Reply-To: <502350.rc2975697320@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev> <502350.rc2975697320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350#discussion_r2976264520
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

> Me too! :o

The comment should strive to give a little bit more info. I don't have time now to run these tests and look at the errors myself to give a suggestion.
