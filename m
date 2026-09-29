From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 12:29:32 +0000
Message-ID: <568020.rc4133448548@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4128582102@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4128582102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4133448548
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/macaulay2/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/macaulay2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  melpaBuild,
> +  fetchFromGitHub,
> +  macaulay2,
> +}:
> +melpaBuild (finalAttrs: {
> +  pname = "macaulay2";
> +  ename = "M2";

The most important part is discoverability, but this should be covered by the description including the term "Macaulay2".  I also think(?) Macaulay2 has exclusive use of the `.m2` filetype, so people who know should know what to look for.  For these reasons, I too lean on the side of keeping the package name the same as it's presented in the package itself.
