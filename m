From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: 0.75.0 -> 0.78.0
Date: Wed, 18 Nov 2026 09:16:14 +0000
Message-ID: <585794.rc4611528653@nixpkgs.nixlore.dev>
In-Reply-To: <585794.patch.22ab7ba00919@nixpkgs.nixlore.dev>
References: <585794@nixpkgs.nixlore.dev> <585794.patch.22ab7ba00919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585794#discussion_r4611528653
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
> @@ -21,25 +21,25 @@
>  # A pure Rust build would lack the Prettier plugin functionality.
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "oxfmt";
> -  version = "0.75.0";
> +  version = "0.78.0";

0.79.0 is now the latest version.

- `version = "0.79.0";`
- `src` hash: `sha256-yhA51CwgFXFUaxIbupoDc/7oyMF46BPoJS9pJco+Sac=`
- `cargoDeps` hash: `sha256-KX/eU+QgIUs8dtNnbWAjOGRGXWWRkzYb5Zppwohgwmc=`
- `pnpmDeps` hash: `sha256-7PH0zHBmcpIt4OOmG5oZA0WJzeLYPh/5axZQeUNWCWs=`
- `pnpm_10` -> `pnpm_11` (argument, `pnpmDeps.pnpm`, `nativeBuildInputs`) and `fetcherVersion = 3;` -> `fetcherVersion = 5;`

https://github.com/Bad3r/nixpkgs/commit/3c09ba8aaad6
