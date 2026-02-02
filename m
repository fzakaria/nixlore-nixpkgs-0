From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vegafusion: init at 2.0.3
Date: Mon, 02 Feb 2026 00:08:03 +0000
Message-ID: <471473.rc2752151185@nixpkgs.nixlore.dev>
In-Reply-To: <471473.patch.3fd02ea2485c@nixpkgs.nixlore.dev>
References: <471473@nixpkgs.nixlore.dev> <471473.patch.3fd02ea2485c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471473#discussion_r2752151185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vegafusion/default.nix b/pkgs/development/python-modules/vegafusion/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-T/4k4ZWiO/AQvCxsbjyLMvV/zKq8ywy2rAQYMsJ73t4=";
> +  };
> +

build-system seems to be missing
