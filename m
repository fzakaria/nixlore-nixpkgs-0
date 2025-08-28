From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lw12: init at 0.9.2
Date: Thu, 28 Aug 2025 19:02:21 +0000
Message-ID: <436652.rc2308294462@nixpkgs.nixlore.dev>
In-Reply-To: <436652.patch.d6d8658bc72b@nixpkgs.nixlore.dev>
References: <436652@nixpkgs.nixlore.dev> <436652.patch.d6d8658bc72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436652#discussion_r2308294462
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lw12/default.nix b/pkgs/development/python-modules/lw12/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "python-lw12";
> +    tag = "v${version}";
> +    hash = "sha256-6zZolUfs1SzCH0DT2YYuP4eXt8Hxv+TYIDgLnR51MAQ=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  # Package has no tests

```suggestion
  # Tests require hardware access
```
