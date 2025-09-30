From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Tue, 30 Sep 2025 10:43:39 +0000
Message-ID: <445674.rc2390845025@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2383830051@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2383830051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2390845025
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0001-cask-bootstrap.diff b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0001-cask-bootstrap.diff

This is what I have in mind: https://github.com/linj-fork/nixpkgs/commits/local/445674-linj/

The last commit `emacsPackages.cask: let cask use its own native compiled results` replaces your 4th commit. I think my proposal is better because it puts the native load path of cask itself together with other native load paths. WDYT?

The second last commit `emacsPackages.cask: improve patch substitution` is optional.
