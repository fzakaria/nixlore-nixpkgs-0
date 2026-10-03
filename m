From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: add fetcherVersion 5
Date: Sat, 03 Oct 2026 20:59:05 +0000
Message-ID: <565315.rc4174830814@nixpkgs.nixlore.dev>
In-Reply-To: <565315.rc4174750378@nixpkgs.nixlore.dev>
References: <565315@nixpkgs.nixlore.dev> <565315.rc4174750378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565315#discussion_r4174830814
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -136,6 +137,17 @@ in
> [...]
> +              virtualStorePath=$(mktemp -d)
> +              # pnpm 10 and pnpm >= 11 use different configuration prefixes.
> +              export npm_config_virtual_store_dir="$virtualStorePath"
> +              export npm_config_global_virtual_store_dir="$virtualStorePath"
> +              export pnpm_config_virtual_store_dir="$virtualStorePath"
> +              export pnpm_config_global_virtual_store_dir="$virtualStorePath"
> +            ''}
> +

updated. thanks!
