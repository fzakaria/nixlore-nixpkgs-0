From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.versatile_thermostat: 9.3.3 -> 10.0.2
Date: Sun, 12 Jul 2026 21:53:03 +0000
Message-ID: <538043.rc3567196843@nixpkgs.nixlore.dev>
In-Reply-To: <538043.rc3567066874@nixpkgs.nixlore.dev>
References: <538043@nixpkgs.nixlore.dev> <538043.rc3567066874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538043#discussion_r3567196843
X-GitHub-Login: geri1701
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

Thanks for catching this! Addressed.
