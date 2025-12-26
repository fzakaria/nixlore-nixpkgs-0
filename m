From: "cilki" <cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v-analyzer: init at 0.0.6-unstable-2025-12-26
Date: Fri, 26 Dec 2025 21:13:51 +0000
Message-ID: <425973.rc2648674661@nixpkgs.nixlore.dev>
In-Reply-To: <425973.rc2648329551@nixpkgs.nixlore.dev>
References: <425973@nixpkgs.nixlore.dev> <425973.rc2648329551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425973#discussion_r2648674661
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v-/v-analyzer/package.nix b/pkgs/by-name/v-/v-analyzer/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  lib,
> +  vlang,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "v-analyzer";
> +  version = "0.0.6-unstable-2025-07-08";

Of course they decide to make a change now :). Bumped.
