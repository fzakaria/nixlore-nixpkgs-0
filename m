From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.sphinxcontrib-mermaid: init at 1.0.0, python3Packages.apeye: init at 1.4.1, python3Packages.autodocsumm: init at 0.2.14, python3Packages.dict2css: init at 0.3.0.post1, python3Packages.sphinx-jinja2-compat: init at 0.4.1, python3Packages.sphinx-toolbox: init at 4.0.0
Date: Fri, 21 Nov 2025 18:17:47 +0000
Message-ID: <463822.rc2550605797@nixpkgs.nixlore.dev>
In-Reply-To: <463822.patch.0e088a2780fb@nixpkgs.nixlore.dev>
References: <463822@nixpkgs.nixlore.dev> <463822.patch.0e088a2780fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463822#discussion_r2550605797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix b/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    whey
> +    whey-pth
> +  ];
> +
> +  dependencies = [
> +    jinja2
> +    markupsafe
> +    (standard-imghdr.overrideAttrs (old: rec {

```suggestion
    (standard-imghdr.overridePythonAttrs (old: rec {
```
I think 🤔
