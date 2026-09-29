From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 05:07:43 +0000
Message-ID: <568020.rc4129827719@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4128582102@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4128582102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4129827719
X-GitHub-Login: jian-lin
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

I suggest the name M2 because it is what their Emacs library is called: M2.el.  I do not know the history of this project and Debian uses `macaulay2` as a name for the Emacs package: [elpa-macaulay2](https://packages.debian.org/unstable/elpa-macaulay2).  You should have more context of this project than I.  I'll leave it to your decision.
