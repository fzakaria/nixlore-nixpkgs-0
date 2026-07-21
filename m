From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Tue, 21 Jul 2026 09:36:43 +0000
Message-ID: <543347.rc3621016482@nixpkgs.nixlore.dev>
In-Reply-To: <543347.patch.e7c911fdffb4@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.patch.e7c911fdffb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3621016482
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/b4-review-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/b4-review-mode/package.nix
> @@ -0,0 +1,18 @@
> +{
> +  lib,
> +  b4,
> +  melpaBuild,
> +}:
> +melpaBuild {

Your commit message still mentions `trivialBuild`, please update it.

> b4's `misc/emacs/b4-review-mode.el` provides a major mode that
highlights the `b4 review` reply editor (autoloading for *.b4-review.eml
files). Package it via trivialBuild, sourced from the b4 package's
`passthru.src-misc` so the version stays in lockstep with b4 itself,
mirroring the b4-review-vim plugin.
