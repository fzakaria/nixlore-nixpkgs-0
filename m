From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.paste: 3.10.1 -> 3.11.0
Date: Tue, 24 Nov 2026 21:07:16 +0000
Message-ID: <592453.rc4686555579@nixpkgs.nixlore.dev>
In-Reply-To: <592453.patch.1bfe6c4f59d2@nixpkgs.nixlore.dev>
References: <592453@nixpkgs.nixlore.dev> <592453.patch.1bfe6c4f59d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592453#discussion_r4686555579
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
> @@ -88,6 +80,7 @@ pythonPackages.buildPythonApplication rec {
>      pyld
>      python-dateutil
>      requests
> +    setuptools_80

This is not allowed.
