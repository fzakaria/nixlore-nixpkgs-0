From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava-dashboards: init at 0.0.0.dev20250929
Date: Sat, 06 Sep 2025 09:55:48 +0000
Message-ID: <432770.rc2326751795@nixpkgs.nixlore.dev>
In-Reply-To: <432770.rc2311457857@nixpkgs.nixlore.dev>
References: <432770@nixpkgs.nixlore.dev> <432770.rc2311457857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432770#discussion_r2326751795
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    hatch-vcs
> +    hatchling
> +  ];
> +
> +  doCheck = false;

I've removed it completely and updated the package. It seems the tests are not failing anymore.
