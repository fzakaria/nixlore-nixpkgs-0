From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ha-linky, nixos/ha-linky: init at 1.8.0
Date: Sun, 30 Aug 2026 01:57:24 +0000
Message-ID: <535785.rc3888212833@nixpkgs.nixlore.dev>
In-Reply-To: <535785.patch.9991adce2077@nixpkgs.nixlore.dev>
References: <535785@nixpkgs.nixlore.dev> <535785.patch.9991adce2077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535785#discussion_r3888212833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/ha-linky/package.nix b/pkgs/by-name/ha/ha-linky/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      --add-flags "$out/lib/node_modules/ha-linky/dist/index.js" \
> +      --set "NODE_PATH" "$out/lib/node_modules/ha-linky/node_modules"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A Home Assistant app to sync Energy dashboards with your Linky smart meter";

```suggestion
    description = "Home Assistant app to sync Energy dashboards with your Linky smart meter";
```
