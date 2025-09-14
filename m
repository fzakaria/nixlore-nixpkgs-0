From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diagrams-builder: disable cairo backend (incompatible with Stackage LTS)
Date: Sun, 14 Sep 2025 09:45:55 +0000
Message-ID: <442761.rc2347225215@nixpkgs.nixlore.dev>
In-Reply-To: <442761.patch.754b53c0f5ed@nixpkgs.nixlore.dev>
References: <442761@nixpkgs.nixlore.dev> <442761.patch.754b53c0f5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442761#discussion_r2347225215
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/diagrams-builder/default.nix b/pkgs/tools/graphics/diagrams-builder/default.nix
> @@ -1,11 +1,11 @@
>  /*
> -  If user need access to more haskell package for building his
> -  diagrams, he simply has to pass these package through the
> -  extra packages function as follow in `config.nix`:
> +  If a user needs access to more haskell package for building their
> +  diagrams, they simply have to pass these package through the
> +  extra packages function, as follows:

```suggestion
  If a user needs access to more haskell packages for building their
  diagrams, they simply have to pass these packages through the
  extra packages function, as follows:
```
