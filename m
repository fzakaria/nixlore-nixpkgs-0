From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Sun, 28 Sep 2025 03:43:15 +0000
Message-ID: <445674.rc2384464445@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2383830051@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2383830051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2384464445
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0001-cask-bootstrap.diff b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0001-cask-bootstrap.diff

I have added `native-comp-eln-load-path`, but I have been unsuccessful at adding the native dir of `cask` to it because of infinite recursion occurring.
