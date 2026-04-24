From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 12:37:47 +0000
Message-ID: <511524.rc3137717812@nixpkgs.nixlore.dev>
In-Reply-To: <511524.patch.b606786817d8@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.patch.b606786817d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3137717812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/batteries/default.nix b/pkgs/development/lean-modules/batteries/default.nix
> @@ -6,17 +7,27 @@
> [...]
>    };
>  
>    leanPackageName = "batteries";
>  
> +  # Pre-build static library for downstream executables.
> +  # TODO: upstream this to batteries
> +  postPatch = ''
> +        substituteInPlace lakefile.toml \

```suggestion
    substituteInPlace lakefile.toml \
```
