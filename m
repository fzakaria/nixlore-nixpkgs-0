From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: 1.9.1 -> 1.10
Date: Tue, 07 Oct 2025 18:06:26 +0000
Message-ID: <449555.rc2411483465@nixpkgs.nixlore.dev>
In-Reply-To: <449555.patch.e3413884e6fb@nixpkgs.nixlore.dev>
References: <449555@nixpkgs.nixlore.dev> <449555.patch.e3413884e6fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449555#discussion_r2411483465
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -60,6 +61,16 @@ rustPlatform.buildRustPackage {
>      dbus
>    ];
>  
> +  nativeCheckInputs = [
> +    gitMinimal
> +  ];
> +
> +  preCheck = ''

You could use `gitSetupHook` instead too ! https://github.com/NixOS/nixpkgs/pull/402320
