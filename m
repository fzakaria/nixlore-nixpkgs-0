From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uutils-{tar,login,hostname}: init
Date: Sat, 17 Jan 2026 21:07:35 +0000
Message-ID: <478872.rc2701575571@nixpkgs.nixlore.dev>
In-Reply-To: <478872.patch.9d19724632d9@nixpkgs.nixlore.dev>
References: <478872@nixpkgs.nixlore.dev> <478872.patch.9d19724632d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478872#discussion_r2701575571
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-hostname/package.nix b/pkgs/by-name/uu/uutils-hostname/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "uutils-hostname";

`uutils-coreutils` already contains `uutils-hostname`, is this implementation different ?
