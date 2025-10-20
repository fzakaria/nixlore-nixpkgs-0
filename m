From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 22:43:34 +0000
Message-ID: <453976.rc2446293124@nixpkgs.nixlore.dev>
In-Reply-To: <453976.rc2446274210@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.rc2446274210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446293124
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pytest-cov-stub,
> +  pytest-django,
> +  nix-update-script,
> +}:
> +
> +buildPythonPackage {
> +  pname = "django-cache-memoize";
> +  version = "0-unstable-2025-05-05";

It's already been requested in https://github.com/peterbe/django-cache-memoize/issues/60. I'm using the GitHub, so tests can be run.
