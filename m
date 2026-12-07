From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.properdocs-theme-{mkdocs,readthedocs}: init at 1.6.7
Date: Mon, 07 Dec 2026 20:19:26 +0000
Message-ID: <586227.rc4831456747@nixpkgs.nixlore.dev>
In-Reply-To: <586227.rc4822751842@nixpkgs.nixlore.dev>
References: <586227@nixpkgs.nixlore.dev> <586227.rc4822751842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586227#discussion_r4831456747
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/properdocs-theme-mkdocs/default.nix b/pkgs/development/python-modules/properdocs-theme-mkdocs/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"properdocs",' ""
> +  '';
> +
> +  build-system = [
> +    hatchling
> +    setuptools

Yes, can't build without it.
