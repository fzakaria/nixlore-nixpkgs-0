From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 13:35:23 +0000
Message-ID: <442910.rc2549785016@nixpkgs.nixlore.dev>
In-Reply-To: <442910.r3492744322@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.r3492744322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2549785016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autodocsumm/default.nix b/pkgs/development/python-modules/autodocsumm/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pythonImportsCheck = [ "autodocsumm" ];
> +
> +  pythonNamespaces = [ "autodocsumm" ];
> +
> +  meta = {
> +    description = "Extended sphinx autodoc including automatic autosummaries";
> +    homepage = "https://github.com/Chilipp/autodocsumm";
> +    license = lib.licenses.asl20;

```suggestion
    license = lib.licenses.asl20;
    maintainers = [ ];
```
