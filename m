From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 13:32:56 +0000
Message-ID: <442910.rc2549778485@nixpkgs.nixlore.dev>
In-Reply-To: <442910.r3492744322@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.r3492744322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2549778485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix b/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pythonImportsCheck = [ "sphinx_jinja2_compat" ];
> +
> +  pythonNamespaces = [ "sphinx_jinja2_compat" ];
> +
> +  meta = {
> +    description = "Patches Jinja2 v3 to restore compatibility with earlier Sphinx versions.";
> +    homepage = "https://github.com/sphinx-toolbox/sphinx-jinja2-compat";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.mit;
    maintainers = [ ];
```
