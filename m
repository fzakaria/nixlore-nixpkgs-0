From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdroidserver: 2.4.3 -> 2.4.3-unstable-2026-01-05
Date: Mon, 13 Jul 2026 18:16:41 +0000
Message-ID: <477514.rc3573080232@nixpkgs.nixlore.dev>
In-Reply-To: <477514.patch.d7dd6f410829@nixpkgs.nixlore.dev>
References: <477514@nixpkgs.nixlore.dev> <477514.patch.d7dd6f410829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477514#discussion_r3573080232
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
> @@ -60,48 +54,51 @@ pythonPackages.buildPythonApplication rec {
> [...]
> +      pillow
> +      platformdirs
> +      asn1crypto
> +      pyyaml
> +      python-vagrant
> +      qrcode
> +      requests
> +      (ruamel-yaml.overrideAttrs (old: {

Use `overrideScope`.
