From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Sun, 19 Jul 2026 08:11:44 +0000
Message-ID: <543347.rc3610171882@nixpkgs.nixlore.dev>
In-Reply-To: <543347.patch.e7c911fdffb4@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.patch.e7c911fdffb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3610171882
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/b4-review-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/b4-review-mode/package.nix
> @@ -0,0 +1,18 @@
> +{
> +  lib,
> +  b4,
> +  trivialBuild,
> +}:
> +trivialBuild {

Please use `melpaBuild`, like all other manual packages.  `trivialBuild` has a few shortcomings.  For example, the autoloading mentioned in the commit message won't work.
