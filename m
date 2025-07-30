From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-olm: init at 1.0.0
Date: Wed, 30 Jul 2025 18:24:06 +0000
Message-ID: <429561.rc2243545722@nixpkgs.nixlore.dev>
In-Reply-To: <429561.rc2243516626@nixpkgs.nixlore.dev>
References: <429561@nixpkgs.nixlore.dev> <429561.rc2243516626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429561#discussion_r2243545722
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +# versionCheckHook,
> +}:
> +
> +buildGoModule rec {
> +  pname = "olm";

unfortunately, [olm](https://search.nixos.org/packages?channel=25.05&show=olm&from=0&size=50&sort=relevance&type=packages&query=olm) already exists so i'm going to adhere to the consensus reached [here](https://github.com/NixOS/nixpkgs/pull/419531#issuecomment-3007443010)
