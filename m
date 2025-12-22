From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Mon, 22 Dec 2025 11:52:31 +0000
Message-ID: <434461.rc2639620561@nixpkgs.nixlore.dev>
In-Reply-To: <434461.rc2630706273@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev> <434461.rc2630706273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#discussion_r2639620561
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

I see. I don't think that's an argument for pinning these versions ahead of time, though - it's not how Nixpkgs generally operates. We should only add overrides if they are actually needed.
