From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.supertonic: init at 1.3.1
Date: Wed, 17 Jun 2026 20:05:14 +0000
Message-ID: <530862.rc3431112133@nixpkgs.nixlore.dev>
In-Reply-To: <530862.patch.4d1b7ff3e0e2@nixpkgs.nixlore.dev>
References: <530862@nixpkgs.nixlore.dev> <530862.patch.4d1b7ff3e0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530862#discussion_r3431112133
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supertonic/default.nix b/pkgs/development/python-modules/supertonic/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-Q2fo9hr+phjayUj2vuVf7UchrWbKLT/JB3GipmdAcx4=";
> +  };

can this be fetched from github, if possible fetching from pypi should be avoided as it's another layer of complexity.
