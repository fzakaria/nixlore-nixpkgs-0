From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Sun, 28 Sep 2025 03:40:49 +0000
Message-ID: <445674.rc2384463596@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2383801085@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2383801085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2384463596
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0001-cask-bootstrap.diff b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0001-cask-bootstrap.diff
> @@ -0,0 +1,48 @@
> [...]
> + 
> + ;;; Code:
> + 
> +-(require 'package)
> +-
> + (defvar cask-directory)
> + 
> + (defconst cask-bootstrap-dir

Removed, and I have patched the file "cask-cli.el" as it referenced the `cask-bootstrap-dir`.
