From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.sphinxcontrib-mermaid: init at 1.0.0, python3Packages.apeye: init at 1.4.1, python3Packages.autodocsumm: init at 0.2.14, python3Packages.dict2css: init at 0.3.0.post1, python3Packages.sphinx-jinja2-compat: init at 0.4.1, python3Packages.sphinx-toolbox: init at 4.0.0
Date: Mon, 24 Nov 2025 13:31:45 +0000
Message-ID: <463822.rc2556305949@nixpkgs.nixlore.dev>
In-Reply-To: <463822.patch.c5fdd717733f@nixpkgs.nixlore.dev>
References: <463822@nixpkgs.nixlore.dev> <463822.patch.c5fdd717733f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463822#discussion_r2556305949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-toolbox/default.nix b/pkgs/development/python-modules/sphinx-toolbox/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "sphinx_toolbox";
> +    hash = "sha256-SMMUUdsuLYxxwDk55yoZ73vJLKeFCmLbY/x7uDlbZ4U=";
> +  };
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
