From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 01:06:50 +0000
Message-ID: <568020.rc4128581006@nixpkgs.nixlore.dev>
In-Reply-To: <568020.r5346341588@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.r5346341588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4128581006
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/macaulay2/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/macaulay2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  macaulay2,
> +}:
> +melpaBuild (finalAttrs: {
> +  pname = "macaulay2";
> +  ename = "M2";
> +
> +  # the version can't contain numbers that start with 0 (e.g. 06)
> +  version = "1.26.6";

This is very likely to become out-of-sync.  In other words, when people bump `macaulay2`, they are likely to not update the version here.
