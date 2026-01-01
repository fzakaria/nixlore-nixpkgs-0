From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forth-lsp: init at 0.4.1-unstable-2025-12-18
Date: Thu, 01 Jan 2026 00:29:50 +0000
Message-ID: <475744.rc2656005698@nixpkgs.nixlore.dev>
In-Reply-To: <475744@nixpkgs.nixlore.dev>
References: <475744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475744#discussion_r2656005698
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/forth-lsp/default.nix b/pkgs/development/tools/language-servers/forth-lsp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "forth-lsp";
> +  version = "0.4.1";

https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
Require upstream to publish tags, or use an unstable version number.
