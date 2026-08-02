From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Sun, 02 Aug 2026 23:13:49 +0000
Message-ID: <548530.rc3700561072@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.ac83c85faff5@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.ac83c85faff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3700561072
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-db-geventpool/default.nix b/pkgs/development/python-modules/django-db-geventpool/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "django-db-geventpool";
> +  version = "4.0.8";
> +  pyproject = true;
> +
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/00/0f/0eaf58738605476b4c1cfad5ae2ed0d062572a73383b204c910e6d92be6c/django_db_geventpool-${version}.tar.gz";
> +    hash = "sha256-jqEA5IFRUnL3bHf03zuzQBzoOMl1SXgtDTD6+ZDQy/Q=";
> +  };

Shouldn't we be using `fetchFromPypi`? Or however it's called

Or from GitHub if that is possible
