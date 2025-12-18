From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Thu, 18 Dec 2025 11:59:52 +0000
Message-ID: <434461.rc2630773568@nixpkgs.nixlore.dev>
In-Reply-To: <434461.r3592264203@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev> <434461.r3592264203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#discussion_r2630773568
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-airflow3/python-package.nix b/pkgs/by-name/ap/apache-airflow3/python-package.nix
> @@ -0,0 +1,470 @@
> [...]
> +    ];
> +
> +    pnpmDeps = pnpm.fetchDeps {
> +      pname = "simple-auth-manager-ui";
> +      version = "0.0.0";
> +      src = "${airflow-src}/airflow-core/src/airflow/api_fastapi/auth/managers/simple/ui";
> +      fetcherVersion = 1;
> +      hash = "sha256-XXA6Ynxvt/KnVT8EsV4z5Nxd5QejZO8iDDEcS04B57A=";

I get a different hash here for aarch64-darwin (did not try other platforms).
