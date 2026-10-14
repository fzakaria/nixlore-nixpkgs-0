From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Wed, 14 Oct 2026 21:55:24 +0000
Message-ID: <568832.rc4276690236@nixpkgs.nixlore.dev>
In-Reply-To: <568832.rc4270479633@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev> <568832.rc4270479633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#discussion_r4276690236
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "zensical";
> +  version = "0.0.62";
> +  pyproject = true;
> +
> +  # We fetch from PyPi, because GitHub repo does not contain all sources.
> +  # The publish process also copies in assets from zensical/ui.
> +  # We could combine sources, but then nix-update won't work.

It's from https://github.com/NixOS/nixpkgs/pull/568829, what do you recommend?
