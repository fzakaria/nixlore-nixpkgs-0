From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Mon, 29 Sep 2025 08:25:33 +0000
Message-ID: <445674.rc2387110620@nixpkgs.nixlore.dev>
In-Reply-To: <445674.r3278499734@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.r3278499734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2387110620
X-GitHub-Login: jian-lin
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

```suggestion
+  (princ "Upgrade not available when installed via Nixpkgs.\n"))
```

This format is more idiomatic.
