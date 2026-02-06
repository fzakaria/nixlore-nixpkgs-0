From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrra: init at 0.9.3
Date: Fri, 06 Feb 2026 13:56:34 +0000
Message-ID: <485430.rc2774282874@nixpkgs.nixlore.dev>
In-Reply-To: <485430.patch.8a69d72e6c2c@nixpkgs.nixlore.dev>
References: <485430@nixpkgs.nixlore.dev> <485430.patch.8a69d72e6c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485430#discussion_r2774282874
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrra/package.nix b/pkgs/by-name/py/pyrra/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  nodejs,
> +  fetchNpmDeps,
> +  npmHooks,
> +  stdenv,
> +}:
> +let

put into buildGoModule
