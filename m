From: "monk3yd" <monk3yd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Tue, 14 Oct 2025 07:18:42 +0000
Message-ID: <451542.rc2428152910@nixpkgs.nixlore.dev>
In-Reply-To: <451542.rc2426520054@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.rc2426520054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2428152910
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +    cargo
> +    rustc
> +    perl
> +  ];
> +  pythonImportsCheck = [ "impit" ];

Thanks! I'll comment them as most of them fail.
