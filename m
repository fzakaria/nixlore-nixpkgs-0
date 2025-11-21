From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 13:28:03 +0000
Message-ID: <442910.rc2549764746@nixpkgs.nixlore.dev>
In-Reply-To: <442910.r3492744322@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.r3492744322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2549764746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "sphinxcontrib.mermaid" ];
> +
> +  pythonNamespaces = [ "sphinxcontrib" ];
> +
> +  meta = {
> +    description = "Mermaid diagrams in yours sphinx powered docs";
> +    homepage = "https://github.com/mgaitan/sphinxcontrib-mermaid";
> +    license = lib.licenses.bsd2;

```suggestion
    license = lib.licenses.bsd2;
    maintainers = [ ];
```
