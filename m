From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oss-rebuild: init at 0-unstable-2025-07-22
Date: Tue, 22 Jul 2025 07:17:35 +0000
Message-ID: <427360.rc2221465020@nixpkgs.nixlore.dev>
In-Reply-To: <427360.rc2221452058@nixpkgs.nixlore.dev>
References: <427360@nixpkgs.nixlore.dev> <427360.rc2221452058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427360#discussion_r2221465020
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oss-rebuild/package.nix b/pkgs/by-name/os/oss-rebuild/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "oss-rebuild";
> +  version = "unstable-2025-07-22";

Ah, fixed on main: https://github.com/nix-community/nix-init/commit/d66e1410c3020b13c67b62462f086d7d080d9735
