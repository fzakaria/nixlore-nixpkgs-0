From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uutils-{acl,procps,sed,util-linux}: init
Date: Thu, 08 Jan 2026 05:45:44 +0000
Message-ID: <476177.rc2670951687@nixpkgs.nixlore.dev>
In-Reply-To: <476177@nixpkgs.nixlore.dev>
References: <476177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476177#discussion_r2670951687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-sed/uutils-util-linux/package.nix b/pkgs/by-name/uu/uutils-sed/uutils-util-linux/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "uutils-util-linux";
> +  version = "0.0.1";

Maybe we should use an unstable version and not that 2 year old release that already logs a bucnh of warnings.
