From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-07-24
Date: Fri, 25 Jul 2025 08:06:11 +0000
Message-ID: <428161.rc2230452393@nixpkgs.nixlore.dev>
In-Reply-To: <428161.patch.a85fdbf4c5a3@nixpkgs.nixlore.dev>
References: <428161@nixpkgs.nixlore.dev> <428161.patch.a85fdbf4c5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428161#discussion_r2230452393
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -174,18 +176,14 @@ in
> [...]
> -
> -      # TODO: Figure out why 2 files extra
> -      substituteInPlace tests/screenshots/tests-file-ui_spec.lua---files\(\)---preview-should-work-after-chdir-#1864 \
> -        --replace-fail "111" "113"
> +          "T[\"files\"][\"icons\"] = new_set({ parametrize = { { \"devicons\" }, { \"mini\" } } })" \
> +          "T[\"files\"][\"icons\"] = new_set({ parametrize = { { \"mini\" } } })"
> +      #
> +      # # TODO: Figure out why 2 files extra

```suggestion

      # TODO: Figure out why 2 files extra
```
