From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmk-cli: init at 0.4.1
Date: Sat, 21 Mar 2026 12:16:38 +0000
Message-ID: <501923.rc2969519801@nixpkgs.nixlore.dev>
In-Reply-To: <501923@nixpkgs.nixlore.dev>
References: <501923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501923#discussion_r2969519801
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmk-cli/package.nix b/pkgs/by-name/zm/zmk-cli/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    west
> +  ];
> +
> +  # dacite<2.0.0,>=1.9.2 not satisfied by version 1.9.1
> +  # mako<2.0.0,>=1.3.10 not satisfied by version 1.3.10.dev0
> +  # ruamel-yaml<0.19.0,>=0.18.17 not satisfied by version 0.19.1
> +  # typer<0.22.0,>=0.21.0 not satisfied by version 0.24.0
> +  pythonRelaxDeps = true;

I tried explicitly listing the packages here but it does not seem to work for `ruamel-yaml`.
