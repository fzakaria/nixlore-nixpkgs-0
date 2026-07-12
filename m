From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.versatile_thermostat: 9.3.3 -> 10.0.2
Date: Sun, 12 Jul 2026 20:31:40 +0000
Message-ID: <538043.rc3567066874@nixpkgs.nixlore.dev>
In-Reply-To: <538043.patch.2fa9e71421e2@nixpkgs.nixlore.dev>
References: <538043@nixpkgs.nixlore.dev> <538043.patch.2fa9e71421e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538043#discussion_r3567066874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vtherm-api/default.nix b/pkgs/development/python-modules/vtherm-api/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "vtherm_api";
> +    tag = finalAttrs.version;
> +    hash = "sha256-8YE9+Y+R6TvBKssRPvDLSdVzonDawWgg01Ngk94eMzM=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ home-assistant ];

```suggestion
```
Please don't propagate the top-level home-assistant package.
It's also not listed upstream: https://github.com/jmcollin78/vtherm_api/blob/0757bd5c7d9f66decd49b9f1337704cd55e5588f/pyproject.toml#L23
