From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dnsglobe: init at 0.5.0
Date: Fri, 04 Sep 2026 15:36:13 +0000
Message-ID: <559938.rc3935541006@nixpkgs.nixlore.dev>
In-Reply-To: <559938.patch.bb7c86d16c87@nixpkgs.nixlore.dev>
References: <559938@nixpkgs.nixlore.dev> <559938.patch.bb7c86d16c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559938#discussion_r3935541006
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsglobe/package.nix b/pkgs/by-name/dn/dnsglobe/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  cargoHash = "sha256-1h8zBS81hNbnYyLiqyqTQRnAaiB5t0SFnqxasAPV6DQ=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  doInstallCheck = true;
> +
> +  versionCheckProgram = [ "${placeholder "out"}/bin/dnsglobe" ];

```suggestion
```
if you just set `meta.mainProgram` this will not be needed.
