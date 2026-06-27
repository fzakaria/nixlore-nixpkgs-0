From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu-mcp-server: init at 1.0.0
Date: Sat, 27 Jun 2026 06:16:30 +0000
Message-ID: <524062.rc3485432333@nixpkgs.nixlore.dev>
In-Reply-To: <524062.patch.d0a6e1a3fc69@nixpkgs.nixlore.dev>
References: <524062@nixpkgs.nixlore.dev> <524062.patch.d0a6e1a3fc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524062#discussion_r3485432333
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu-mcp-server/package.nix b/pkgs/by-name/op/opentofu-mcp-server/package.nix
> @@ -0,0 +1,67 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchPnpmDeps,
> +  nodejs,
> +  nix-update-script,
> +  pnpm_8,

Why?
