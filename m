From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.2.0-rc.2
Date: Sun, 11 Oct 2026 00:23:38 +0000
Message-ID: <571214.rc4239707188@nixpkgs.nixlore.dev>
In-Reply-To: <571214.patch.50e07b2bb66c@nixpkgs.nixlore.dev>
References: <571214@nixpkgs.nixlore.dev> <571214.patch.50e07b2bb66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571214#discussion_r4239707188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +        ln -sfn "../.pnpm/node_modules/$scope_name/$(basename "$pkg")" \
> +          "$out/libexec/dsh/node_modules/$scope_name/$(basename "$pkg")"
> +      done
> +    done
> +
> +    # --expose-internals is required by the HMR service and the loader's
> +    # internal module loader; it must precede the script path so it lands in
> +    # process.execArgv. Depends on Node internals, not a stable API.

```suggestion
    # --expose-internals is required by the HMR service and the loader's internal module loader
```
