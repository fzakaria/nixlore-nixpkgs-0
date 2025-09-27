From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Sat, 27 Sep 2025 03:29:00 +0000
Message-ID: <445674.rc2383801085@nixpkgs.nixlore.dev>
In-Reply-To: <445674.patch.0749d7abed04@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.patch.0749d7abed04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2383801085
X-GitHub-Login: jian-lin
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

not needed any more

Do not forget to also delete its reference in other files.
