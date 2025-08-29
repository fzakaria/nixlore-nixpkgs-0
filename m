From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyosoenergyapi: init at 1.2.4
Date: Fri, 29 Aug 2025 18:45:10 +0000
Message-ID: <438105.rc2310862647@nixpkgs.nixlore.dev>
In-Reply-To: <438105.patch.e379076e2dbc@nixpkgs.nixlore.dev>
References: <438105@nixpkgs.nixlore.dev> <438105.patch.e379076e2dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438105#discussion_r2310862647
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyosoenergyapi/default.nix b/pkgs/development/python-modules/pyosoenergyapi/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tag = version;
> +    hash = "sha256-hpbmiSOLawKVSh7BGV70bRi45HCDKmdxEEhCOdJuIww=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeBuildInputs = [
> +    unasync

into build-system
