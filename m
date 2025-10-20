From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 23:14:42 +0000
Message-ID: <453976.rc2446328518@nixpkgs.nixlore.dev>
In-Reply-To: <453976.rc2446274210@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.rc2446274210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446328518
X-GitHub-Login: dotlambda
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

But then we can still set the correct version and use the commit corresponding to it.
