From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.nix3: init at 0-unstable-2025-03-15
Date: Sun, 16 Aug 2026 20:23:58 +0000
Message-ID: <552973.rc3792742084@nixpkgs.nixlore.dev>
In-Reply-To: <552973.patch.971179556820@nixpkgs.nixlore.dev>
References: <552973@nixpkgs.nixlore.dev> <552973.patch.971179556820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552973#discussion_r3792742084
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nix3/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nix3/package.nix

A general suggestion:

Since we automatically generate all Emacs lisp pkgs of (Non-)GNU ELPA and MELPA in Nixpkgs, we try to minimize the number of manual packages.

Could you ask upstream if they will release this package to some of those ELPAs? If they will release it soon, we recommend waiting for that and not adding it as a manual package now. If that will take some time or will not happen, we can consider adding this manual package.


cc upstream author @akirak
