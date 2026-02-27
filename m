From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] supabase-py: 2.27.2 -> 2.28.0
Date: Fri, 27 Feb 2026 03:33:55 +0000
Message-ID: <494511.rc2862326606@nixpkgs.nixlore.dev>
In-Reply-To: <494511.patch.89f6b2876cef@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev> <494511.patch.89f6b2876cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511#discussion_r2862326606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase/default.nix b/pkgs/development/python-modules/supabase/default.nix
> @@ -2,50 +2,65 @@
> [...]
> +  sourceRoot = "${src.name}/src/supabase";
> +
> +  build-system = [ uv-build ];
>  
> -  # FIXME remove for supabase >= 2.18.0
> -  pythonRelaxDeps = true;
> +  pythonRelaxDeps = false;
> +

```suggestion
```
