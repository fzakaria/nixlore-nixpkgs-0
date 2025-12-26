From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v-analyzer: init at 0.0.6-unstable-2025-12-26
Date: Fri, 26 Dec 2025 14:43:32 +0000
Message-ID: <425973.rc2648329551@nixpkgs.nixlore.dev>
In-Reply-To: <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
References: <425973@nixpkgs.nixlore.dev> <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425973#discussion_r2648329551
X-GitHub-Login: acid-bong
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

let's bump the commit: https://github.com/vlang/v-analyzer/commit/f7a51cbb2b39dea1dd6962dde8c982cf0af7d261 (should become "-unstable-2025-12-26")
