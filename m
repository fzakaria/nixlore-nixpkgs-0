From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: disable auto-update
Date: Mon, 04 Aug 2025 22:48:18 +0000
Message-ID: <431022.rc2252724589@nixpkgs.nixlore.dev>
In-Reply-To: <431022.patch.cfade6d2ae81@nixpkgs.nixlore.dev>
References: <431022@nixpkgs.nixlore.dev> <431022.patch.cfade6d2ae81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431022#discussion_r2252724589
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
> @@ -81,6 +81,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
>        nixos-test-driver-busybox = nixosTests.nixos-test-driver.busybox;
>      };
> +    # Updating ruff are merged into staging-next due to NixOS tests. Disabling r-ryantm update bot:

have to ask about why staging-next ? 
specifically https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging


> The staging-next branch should then only receive changes that fix Hydra builds; for anything else, ask the [Staging room](https://matrix.to/#/#staging:nixos.org) first
