From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Sun, 19 Jul 2026 17:00:41 +0000
Message-ID: <540737.rc3610978679@nixpkgs.nixlore.dev>
In-Reply-To: <540737.patch.796d9b532da6@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev> <540737.patch.796d9b532da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737#discussion_r3610978679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet-web/default.nix b/pkgs/development/python-modules/flet-web/default.nix
> @@ -19,13 +19,20 @@ buildPythonPackage rec {
>  
>    sourceRoot = "${src.name}/sdk/python/packages/flet-web";
>  
> -  build-system = [ poetry-core ];
> +  build-system = [ setuptools ];
>  
> +  # Upstream requires uvicorn[standard] (websockets, httptools, …).

```suggestion
```
