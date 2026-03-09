From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysh: init at 1.0.4
Date: Mon, 09 Mar 2026 22:48:11 +0000
Message-ID: <486570.rc2908335318@nixpkgs.nixlore.dev>
In-Reply-To: <486570.patch.495330d3dec4@nixpkgs.nixlore.dev>
References: <486570@nixpkgs.nixlore.dev> <486570.patch.495330d3dec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486570#discussion_r2908335318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polysh/package.nix b/pkgs/by-name/po/polysh/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "innogames";
> +    repo = "polysh";
> +    rev = "polysh-0.15";
> +    hash = "sha256-+GfjFrh9S0+2SoxradflGWsGV9p6GCKmdnBNLW8OKNA=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "innogames";
    repo = "polysh";
    rev = "polysh-0.15";
    hash = "sha256-+GfjFrh9S0+2SoxradflGWsGV9p6GCKmdnBNLW8OKNA=";
  };

  build-system = with python311Packages; [
    hatchling
  ];
```
