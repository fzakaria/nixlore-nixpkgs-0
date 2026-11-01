From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbx-desktop: init at 0.6.14
Date: Sun, 01 Nov 2026 01:41:19 +0000
Message-ID: <564128.rc4434027148@nixpkgs.nixlore.dev>
In-Reply-To: <564128.patch.14ee1174b38c@nixpkgs.nixlore.dev>
References: <564128@nixpkgs.nixlore.dev> <564128.patch.14ee1174b38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564128#discussion_r4434027148
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbx-desktop/package.nix b/pkgs/by-name/db/dbx-desktop/package.nix
> @@ -0,0 +1,112 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  cargo-tauri,
> +  nodejs,
> +  pnpm,

Pin `pnpm` to `pnpm_10` to resolve the `ERR_PNPM_LOCKFILE_CONFIG_MISMATCH` error in later versions.
