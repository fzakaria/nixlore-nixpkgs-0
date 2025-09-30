From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Tue, 30 Sep 2025 02:28:57 +0000
Message-ID: <445674.rc2389687881@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2387110620@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2387110620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2389687881
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0002-cask-cli-upgrade-cask-disable.diff b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0002-cask-cli-upgrade-cask-disable.diff
> @@ -0,0 +1,32 @@
> [...]
> +-    (require 'git)
> +-    (let ((git-repo cask-directory))
> +-      (if (s-present? (git-run "status" "--porcelain"))
> +-          (error "Cannot update Cask because of dirty tree")
> +-        (git-pull)))))
> ++  "Disabled in Nixpkgs as this function requires that Cask is installed using Git."
> ++  (princ "Upgrade not available when installed via Nixpkgs.\n")
> ++)

Noted. Revised.
