From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.nethack: init
Date: Mon, 15 Sep 2025 01:13:24 +0000
Message-ID: <442997.rc2347706570@nixpkgs.nixlore.dev>
In-Reply-To: <442997.rc2347639570@nixpkgs.nixlore.dev>
References: <442997@nixpkgs.nixlore.dev> <442997.rc2347639570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442997#discussion_r2347706570
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix

`melpa-packages.nix` sounds better than a manual package.  Some benefits of being a MELPA package:
- you do not have to manually update it in Nixpkgs, its bump is done with all other elisp packages
- https://github.com/nix-community/emacs-overlay provides its up-to-date version
