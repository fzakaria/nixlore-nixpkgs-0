From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Thu, 19 Feb 2026 21:34:21 +0000
Message-ID: <485482.rc2830276479@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.b7f4508f53a8@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.b7f4508f53a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r2830276479
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inventree/default.nix b/pkgs/development/python-modules/inventree/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  dependencies = [
> +    requests
> +    flake8
> +    wheel

`wheel` should probably be removed.

Also, is `flake8` really a dependency? What about `coverage`? They seem like development deps.
