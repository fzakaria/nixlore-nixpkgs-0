From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: disable auto-update
Date: Mon, 04 Aug 2025 20:59:07 +0000
Message-ID: <431022.rc2252571257@nixpkgs.nixlore.dev>
In-Reply-To: <431022.rc2252557077@nixpkgs.nixlore.dev>
References: <431022@nixpkgs.nixlore.dev> <431022.rc2252557077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431022#discussion_r2252571257
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
> @@ -81,6 +81,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
>        nixos-test-driver-busybox = nixosTests.nixos-test-driver.busybox;
>      };
> +    # Updating ruff needs to be done on staging. Disabling r-ryantm update bot:

Sister PR for uv is now open at  #431025, it should cover `python3Packages.{uv,uv-build}` too.
