From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wiktextract: init at 1.99.7-unstable-2026-03-26
Date: Sat, 28 Mar 2026 15:09:48 +0000
Message-ID: <441239.rc3004932871@nixpkgs.nixlore.dev>
In-Reply-To: <441239.rc3003759701@nixpkgs.nixlore.dev>
References: <441239@nixpkgs.nixlore.dev> <441239.rc3003759701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441239#discussion_r3004932871
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediawiki-langcodes/default.nix b/pkgs/development/python-modules/mediawiki-langcodes/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  setuptools,
> +  fetchPypi,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {

Yes, this feature was not supported when I added this Nix derivation x).
