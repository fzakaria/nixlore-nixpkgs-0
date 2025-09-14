From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.nethack: init
Date: Sun, 14 Sep 2025 23:21:16 +0000
Message-ID: <442997.rc2347639570@nixpkgs.nixlore.dev>
In-Reply-To: <442997.patch.89c6b7eca580@nixpkgs.nixlore.dev>
References: <442997@nixpkgs.nixlore.dev> <442997.patch.89c6b7eca580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442997#discussion_r2347639570
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix

We try to minimize the number of manual elisp packages.  Please consider contributing this package to (non-)GNU-(devel) ELPA or MELPA first.  If a package is in one of those ELPAs, it will be automatically included in Nixpkgs after the next version bump of all elisp packages.
