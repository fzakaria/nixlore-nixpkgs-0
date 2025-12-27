From: "duranmartin" <duranmartin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rocketcea: init at 1.2.1
Date: Sat, 27 Dec 2025 11:47:48 +0000
Message-ID: <474253.rc2649101624@nixpkgs.nixlore.dev>
In-Reply-To: <474253.rc2649015651@nixpkgs.nixlore.dev>
References: <474253@nixpkgs.nixlore.dev> <474253.rc2649015651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474253#discussion_r2649101624
X-GitHub-Login: duranmartin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rocketcea/default.nix b/pkgs/development/python-modules/rocketcea/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "sonofeft";
> +    repo = "RocketCEA";
> +    rev = "v${version}";
> +    hash = "sha256-nklc6aofTeOT8LJ//c8R/Ch9tJueJ+yHKLVsMukKmnY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gcc

removed gcc
