From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.entsoe-apy: init at 0.5.1
Date: Wed, 22 Oct 2025 21:58:38 +0000
Message-ID: <451742.rc2453442110@nixpkgs.nixlore.dev>
In-Reply-To: <451742.patch.df3b829c1acf@nixpkgs.nixlore.dev>
References: <451742@nixpkgs.nixlore.dev> <451742.patch.df3b829c1acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451742#discussion_r2453442110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xsdata-pydantic/default.nix b/pkgs/development/python-modules/xsdata-pydantic/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    xsdata
> +    pydantic
> +  ];
> +

Can we execute the tests https://github.com/tefra/xsdata-pydantic/tree/main/tests ?
