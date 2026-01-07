From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Wed, 07 Jan 2026 14:03:07 +0000
Message-ID: <434461.rc2668587721@nixpkgs.nixlore.dev>
In-Reply-To: <434461.rc2630706273@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev> <434461.rc2630706273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#discussion_r2668587721
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-airflow3/package.nix b/pkgs/by-name/ap/apache-airflow3/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +        version = "3.1.45";
> +        src = fetchFromGitHub {
> +          owner = "gitpython-developers";
> +          repo = "GitPython";
> +          rev = "refs/tags/${version}";
> +          hash = "sha256-VHnuHliZEc/jiSo/Zi9J/ipAykj7D6NttuzPZiE8svM=";
> +        };
> +      });

I hope that once we get this package up to date, we will have far fewer special pins to make. We just need to keep it up to date consistently, I believe.
