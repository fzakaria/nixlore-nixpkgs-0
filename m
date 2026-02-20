From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-rs: init at 0-unstable-2025-10-09
Date: Fri, 20 Feb 2026 00:11:50 +0000
Message-ID: <491595.rc2830750282@nixpkgs.nixlore.dev>
In-Reply-To: <491595.patch.e2607465548e@nixpkgs.nixlore.dev>
References: <491595@nixpkgs.nixlore.dev> <491595.patch.e2607465548e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491595#discussion_r2830750282
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weechat-matrix-rs/package.nix b/pkgs/by-name/we/weechat-matrix-rs/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  openssl,
> +  sqlite,
> +  runCommand,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "weechat-matrix-rs";
> +  version = "0.1.0-unstable-2026-02-17";

This project doesn't have a tag/release yet, so `version` should start with `0-unstable-`

Also:

> If a package is a commit from a repository without a version assigned, then the `version` attribute should be the latest upstream version preceding that commit, followed by `-unstable-` and the **date of the (fetched) commit**.

The date of the fetched commit is 2025-10-09.

See [pkgs/README.md#versioning](https://github.com/NixOS/nixpkgs/blob/73d9a1c6ec12965be0fdfae4d160ea6cdb88add9/pkgs/README.md#versioning).
