From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomlc17: init at 250712
Date: Fri, 08 Aug 2025 18:14:21 +0000
Message-ID: <432041.rc2263722327@nixpkgs.nixlore.dev>
In-Reply-To: <432041.patch.52f6dc3efc4c@nixpkgs.nixlore.dev>
References: <432041@nixpkgs.nixlore.dev> <432041.patch.52f6dc3efc4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432041#discussion_r2263722327
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlc17/package.nix b/pkgs/by-name/to/tomlc17/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tomlc17";
> +  version = "250712";

ah yes, one more thing: the title (of both commit and PR) should contain the `version` value, not `src.tag` one -- without R, to be specific
