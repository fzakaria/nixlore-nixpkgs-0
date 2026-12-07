From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.properdocs-theme-{mkdocs,readthedocs}: init at 1.6.7
Date: Mon, 07 Dec 2026 08:34:23 +0000
Message-ID: <586227.rc4822707227@nixpkgs.nixlore.dev>
In-Reply-To: <586227.patch.6c7e2279d2a8@nixpkgs.nixlore.dev>
References: <586227@nixpkgs.nixlore.dev> <586227.patch.6c7e2279d2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586227#discussion_r4822707227
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/properdocs-theme-readthedocs/default.nix b/pkgs/development/python-modules/properdocs-theme-readthedocs/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "properdocs_theme_readthedocs"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

```suggestion
```
Not needed for python packages (it's already the default)
