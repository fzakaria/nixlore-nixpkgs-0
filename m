From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forth-lsp: init at 0.4.1-unstable-2025-12-18
Date: Thu, 01 Jan 2026 00:47:12 +0000
Message-ID: <475744.rc2656012830@nixpkgs.nixlore.dev>
In-Reply-To: <475744.patch.e384c7c3c1cf@nixpkgs.nixlore.dev>
References: <475744@nixpkgs.nixlore.dev> <475744.patch.e384c7c3c1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475744#discussion_r2656012830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forth-lsp/package.nix b/pkgs/by-name/fo/forth-lsp/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "forth-lsp";
> +  version = "unstable-2025-12-18";

It must start with a digit. Why not read the documentation?
