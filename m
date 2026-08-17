From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maia3: init at 0.1.0-unstable-2026-05-25
Date: Mon, 17 Aug 2026 15:14:32 +0000
Message-ID: <545823.rc3797049868@nixpkgs.nixlore.dev>
In-Reply-To: <545823.rc3797047814@nixpkgs.nixlore.dev>
References: <545823@nixpkgs.nixlore.dev> <545823.rc3797047814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545823#discussion_r3797049868
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maia3/default.nix b/pkgs/development/python-modules/maia3/default.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  huggingface-hub,
> +  numpy,
> +  chess, # == python-chess

~~the `python-chess` python dependency has been named `chess` in nixpkgs for some reason~~

update: it has been moved upstream https://pypi.org/project/python-chess/
