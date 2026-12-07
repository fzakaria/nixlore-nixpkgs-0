From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.properdocs-theme-{mkdocs,readthedocs}: init at 1.6.7
Date: Mon, 07 Dec 2026 08:39:11 +0000
Message-ID: <586227.rc4822748867@nixpkgs.nixlore.dev>
In-Reply-To: <586227.patch.7d068fbe8d4e@nixpkgs.nixlore.dev>
References: <586227@nixpkgs.nixlore.dev> <586227.patch.7d068fbe8d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586227#discussion_r4822748867
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/properdocs-theme-mkdocs/default.nix b/pkgs/development/python-modules/properdocs-theme-mkdocs/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  sourceRoot = "${finalAttrs.src.name}/packages/properdocs-theme-mkdocs";
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"properdocs",' ""
> +  '';
> +

```suggestion
```
