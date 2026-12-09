From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Wed, 09 Dec 2026 15:27:54 +0000
Message-ID: <578423.rc4858956206@nixpkgs.nixlore.dev>
In-Reply-To: <578423.patch.116dabbda839@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev> <578423.patch.116dabbda839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423#discussion_r4858956206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209152754.JTTyJSjIgHcGdLk8uxxLudNSxOIoLH2tlfUr35BL-oA@z>

> diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
> @@ -13,6 +13,14 @@ let
>    pythonPackages = python3Packages.overrideScope (
>      final: prev: {
>        paste = prev.paste.override { setuptools = prev.setuptools_80; };
> +      wtforms = prev.wtforms.overridePythonAttrs (oldAttrs: {
> +        version = "3.2.1";

I don't think people will appreciate this. Can we just copy it next to a 3_2? You can set me as a maintainer.
