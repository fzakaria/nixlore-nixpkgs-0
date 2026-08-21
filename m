From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kate-discord-rpc: init at 0-unstable-2026-03-17
Date: Fri, 21 Aug 2026 15:33:17 +0000
Message-ID: <555102.rc3831540414@nixpkgs.nixlore.dev>
In-Reply-To: <555102.patch.b31c23ca52b7@nixpkgs.nixlore.dev>
References: <555102@nixpkgs.nixlore.dev> <555102.patch.b31c23ca52b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555102#discussion_r3831540414
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kate-discord-rpc/package.nix b/pkgs/by-name/ka/kate-discord-rpc/package.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, kdePackages
> +, rapidjson
> +}:

The argument list uses the older “leading comma” style; most `pkgs/by-name` packages are formatted with nixfmt-style arguments (`{ lib, stdenv, ... }:` with trailing commas). Please reformat to match the prevailing convention (e.g. `pkgs/by-name/ka/karp/package.nix:1-12`, `pkgs/by-name/ka/kara/package.nix:1-8`).
