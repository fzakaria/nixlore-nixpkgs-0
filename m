From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rizin: add `binutils` dependency
Date: Wed, 19 Nov 2025 13:16:32 +0000
Message-ID: <462846.rc2541975633@nixpkgs.nixlore.dev>
In-Reply-To: <462846.rc2541361249@nixpkgs.nixlore.dev>
References: <462846@nixpkgs.nixlore.dev> <462846.rc2541361249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462846#discussion_r2541975633
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -107,6 +108,7 @@ let
>        xxHash
>        xz
>        zstd
> +      binutils

Nix doesn't work like pacman or apt, it doesn't generate a list of dependencies based on your input. One derivation would only depend on another one because the former contains the store path of the latter.
