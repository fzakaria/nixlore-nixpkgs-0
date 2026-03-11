From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvzge: init at 0.7.1
Date: Wed, 11 Mar 2026 23:48:45 +0000
Message-ID: <495401.rc2921547356@nixpkgs.nixlore.dev>
In-Reply-To: <495401.patch.1cf9198c8dd9@nixpkgs.nixlore.dev>
References: <495401@nixpkgs.nixlore.dev> <495401.patch.1cf9198c8dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495401#discussion_r2921547356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvzge/package.nix b/pkgs/by-name/pv/pvzge/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      "description": "${finalAttrs.meta.description}",
> +      "main": "main.js",
> +      "author": "Gaozih"
> +    }
> +    JSON
> +    cp ${./main.js} $phome/main.js
> +
> +    makeWrapper ${lib.getExe electron} $out/bin/${finalAttrs.meta.mainProgram} \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/pvzge \
```
