From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wealthfolio-server: init at 3.5.2, nixos/wealthfolio: init
Date: Thu, 21 May 2026 01:51:22 +0000
Message-ID: <522410.rc3278149779@nixpkgs.nixlore.dev>
In-Reply-To: <522410.patch.dc4c196c3512@nixpkgs.nixlore.dev>
References: <522410@nixpkgs.nixlore.dev> <522410.patch.dc4c196c3512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522410#discussion_r3278149779
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +      cp -R ${frontend}/* $out/share/wealthfolio/dist/
> +
> +      wrapProgram $out/bin/wealthfolio-server \
> +        --set WF_STATIC_DIR "$out/share/wealthfolio/dist"
> +    '';
> +
> +    passthru.updateScript = nix-update-script { };

```suggestion
```

This does not actually do anything, as this package is tracked by Repology (see https://github.com/NixOS/nixpkgs/pull/502056)
