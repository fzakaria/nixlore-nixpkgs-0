From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Sat, 25 Oct 2025 13:54:34 +0000
Message-ID: <455502.rc2462818541@nixpkgs.nixlore.dev>
In-Reply-To: <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2462818541
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    inherit (finalAttrs) src missingHashes patches;
> +    hash = "sha256-uboftr6iRQ3QSDIi3nf/p/hsjDXJxJ7DO/gp/8qYFGk=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ${lib.getExe yarn-berry} build

```suggestion
    yarn-berry build
```
add it to nativeBuildInputs
