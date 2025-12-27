From: "duranmartin" <duranmartin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rocketcea: init at 1.2.1
Date: Sat, 27 Dec 2025 11:47:25 +0000
Message-ID: <474253.rc2649101491@nixpkgs.nixlore.dev>
In-Reply-To: <474253.rc2649015918@nixpkgs.nixlore.dev>
References: <474253@nixpkgs.nixlore.dev> <474253.rc2649015918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474253#discussion_r2649101491
X-GitHub-Login: duranmartin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rocketcea/default.nix b/pkgs/development/python-modules/rocketcea/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  build-system = [
> +    meson-python
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [

Resolved, thank you.
