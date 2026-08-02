From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Sun, 02 Aug 2026 23:13:30 +0000
Message-ID: <548530.rc3700560563@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.ac83c85faff5@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.ac83c85faff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3700560563
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-db-geventpool/default.nix b/pkgs/development/python-modules/django-db-geventpool/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fetchurl,
> +  hatchling,
> +  django,
> +  psycopg,
> +  gevent,
> +}:
> +
> +buildPythonPackage rec {

Use final attrs
