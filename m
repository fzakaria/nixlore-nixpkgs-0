From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: v0.27.1 -> v0.29.3
Date: Sun, 21 Dec 2025 17:13:33 +0000
Message-ID: <471957.rc2637967534@nixpkgs.nixlore.dev>
In-Reply-To: <471957.patch.cee0fc6e3609@nixpkgs.nixlore.dev>
References: <471957@nixpkgs.nixlore.dev> <471957.patch.cee0fc6e3609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471957#discussion_r2637967534
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
> @@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
>      };
>  
>      fetcherVersion = 1;
> -    hash = "sha256-rFMLmqPEvP6Vn7VNmE2tGsnv9YPMaL1aktwTsnjv5+M=";
> +    hash = "sha256-p2J7GBncw+ZQBNBcPwPh5TfzNi1LO4oEnUJQXlqw+gQ=";

I got a hash mismatch:

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/vixd6q4cs07k45vnammnb8r76fd2c0s9-karakeep-pnpm-deps.drv':
┃          specified: sha256-p2J7GBncw+ZQBNBcPwPh5TfzNi1LO4oEnUJQXlqw+gQ=
┃             got:    sha256-qIKqBSY62y4hl8ZZ8bBxuEcaqUoHRoGdYcMT1CISCBI=

```

Can I suggest to bump the `fetcherVersion` to 3?
