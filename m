From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wealthfolio-server: init at 3.5.2, nixos/wealthfolio: init
Date: Thu, 21 May 2026 01:49:14 +0000
Message-ID: <522410.rc3278144087@nixpkgs.nixlore.dev>
In-Reply-To: <522410.patch.dc4c196c3512@nixpkgs.nixlore.dev>
References: <522410@nixpkgs.nixlore.dev> <522410.patch.dc4c196c3512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522410#discussion_r3278144087
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +        --set WF_STATIC_DIR "$out/share/wealthfolio/dist"
> +    '';
> +
> +    passthru.updateScript = nix-update-script { };
> +
> +    meta = {
> +      description = "Self-hosted web app for Wealthfolio";
> +      homepage = "https://wealthfolio.app/";

```suggestion
      homepage = "https://wealthfolio.app/";
      changelog = "https://github.com/wealthfolio/wealthfolio/releases/tag/${finalAttrs.src.tag}";
      mainProgram = "wealthfolio-server";
```
