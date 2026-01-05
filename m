From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.8 -> 0.0.9
Date: Mon, 05 Jan 2026 14:48:02 +0000
Message-ID: <477160.rc2661759188@nixpkgs.nixlore.dev>
In-Reply-To: <477160.rc2661702307@nixpkgs.nixlore.dev>
References: <477160@nixpkgs.nixlore.dev> <477160.rc2661702307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477160#discussion_r2661759188
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
> @@ -62,6 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=python_environment::ty_environment_and_active_environment"
>      "--skip=python_environment::ty_environment_is_only_environment"
>      "--skip=python_environment::ty_environment_is_system_not_virtual"
> +    "--skip=python_environment::ty_environment_and_discovered_venv"

Good catch! Will sort next time if I remember.
