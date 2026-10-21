From: "wsipak" <wsipak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kconfig-lsp: init at 0.4.0
Date: Wed, 21 Oct 2026 19:34:24 +0000
Message-ID: <567214.rc4341110223@nixpkgs.nixlore.dev>
In-Reply-To: <567214.rc4331221943@nixpkgs.nixlore.dev>
References: <567214@nixpkgs.nixlore.dev> <567214.rc4331221943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567214#discussion_r4341110223
X-GitHub-Login: wsipak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kconfig-lsp/package.nix b/pkgs/by-name/kc/kconfig-lsp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkgs,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "kconfig-lsp";
> +  version = "0.2.0";

done! the version here, the hashes, and the version in the commit message as well.
