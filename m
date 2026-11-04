From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fair-async-rlock: init at 1.0.7
Date: Wed, 04 Nov 2026 14:05:46 +0000
Message-ID: <582904.rc4468513203@nixpkgs.nixlore.dev>
In-Reply-To: <582904.patch.c51ff58dbefc@nixpkgs.nixlore.dev>
References: <582904@nixpkgs.nixlore.dev> <582904.patch.c51ff58dbefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582904#discussion_r4468513203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fair-async-rlock/default.nix b/pkgs/development/python-modules/fair-async-rlock/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "fair-async-rlock";
> +  version = "1.0.7";
> +  pyproject = true;
> +
> +  src = fetchPypi {

fetch from the primary source
