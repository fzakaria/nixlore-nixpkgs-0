From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Mon, 29 Sep 2025 08:42:01 +0000
Message-ID: <445674.rc2387155476@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2383830051@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2383830051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2387155476
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0001-cask-bootstrap.diff b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0001-cask-bootstrap.diff

The infinite recursion can be avoided by using `placeholder "out"` after changing some other code related to the patch.  However, I think the current implementation is good enough and the `cask` native comp load path can be added in the future PR. Could use a TODO comment though.
