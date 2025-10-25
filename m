From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unconditionally apply GHC patches waiting on upstream developments
Date: Sat, 25 Oct 2025 09:10:39 +0000
Message-ID: <455401.rc2462682359@nixpkgs.nixlore.dev>
In-Reply-To: <455401.patch.43cc9f578ad2@nixpkgs.nixlore.dev>
References: <455401@nixpkgs.nixlore.dev> <455401.patch.43cc9f578ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455401#discussion_r2462682359
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -271,8 +259,20 @@
>          })
>        ]
>  
> -      # Missing ELF symbols
> -      ++ lib.optionals stdenv.targetPlatform.isAndroid [
> +      # Unconditionally applied while we wait for upstream developments
> +      # (issue/fix/merge/release) to inform specific guards

```suggestion
      # Unconditionally applied while we wait for upstream developments
      # (issue/fix/merge/release) to inform specific guards.
```

I'm not sure what is meant with "to inform specific guards".
