From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wealthfolio-server: init at 3.5.2, nixos/wealthfolio: init
Date: Thu, 21 May 2026 01:53:32 +0000
Message-ID: <522410.rc3278155492@nixpkgs.nixlore.dev>
In-Reply-To: <522410.patch.dc4c196c3512@nixpkgs.nixlore.dev>
References: <522410@nixpkgs.nixlore.dev> <522410.patch.dc4c196c3512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522410#discussion_r3278155492
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +        export BUILD_TARGET=web
> +        pnpm --filter frontend... build
> +      '';
> +
> +      installPhase = ''
> +        mkdir -p $out
> +        cp -R dist/* $out/
> +      '';

```suggestion
      '';
      
      inherit (finalAttrs) meta;
```
