From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bt-decode: init at 0.8.0
Date: Thu, 30 Apr 2026 04:38:26 +0000
Message-ID: <514642.rc3165661934@nixpkgs.nixlore.dev>
In-Reply-To: <514642.patch.d31862feaf8e@nixpkgs.nixlore.dev>
References: <514642@nixpkgs.nixlore.dev> <514642.patch.d31862feaf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514642#discussion_r3165661934
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bt-decode/default.nix b/pkgs/development/python-modules/bt-decode/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cargoSetupHook
> +    maturinBuildHook
> +  ];
> +
> +  dependencies = [ toml ];
> +
> +  pythonImportsCheck = [ "bt_decode" ];
> +

could you run these? https://github.com/latent-to/bt-decode/tree/main/tests
