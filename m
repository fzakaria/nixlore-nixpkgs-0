From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Tue, 05 May 2026 14:02:28 +0000
Message-ID: <516854.rc3189033591@nixpkgs.nixlore.dev>
In-Reply-To: <516854.patch.dd55b9687188@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.patch.dd55b9687188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3189033591
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1240,6 +1240,39 @@ in
> [...]
> +            "-bundle -undefined dynamic_lookup"
> +          else
> +            "-shared";
> +      };
> +      meta = {
> +        mainProgram = "tomlua";
> +        maintainers = [ lib.maintainers.birdee ];
> +        homepage = "https://github.com/BirdeeHub/tomlua";

```suggestion
        homepage = "https://github.com/BirdeeHub/tomlua";
        changelog = "https://github.com/BirdeeHub/tomlua/releases/tag/${finalAttrs.src.tag}";
```
