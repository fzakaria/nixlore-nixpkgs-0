From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Tue, 05 May 2026 14:03:34 +0000
Message-ID: <516854.rc3189041170@nixpkgs.nixlore.dev>
In-Reply-To: <516854.patch.dd55b9687188@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.patch.dd55b9687188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3189041170
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1240,6 +1240,39 @@ in
>      ];
>    });
>  
> +  tomlua = final.toLuaModule (
> +    lua.stdenv.mkDerivation (finalAttrs: {
> +      pname = "tomlua";
> +      version = "1.1.4";

```suggestion
      version = "1.1.4";
      
      __structuredAttrs = true;
      strictDeps = true;

```
