From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sun, 19 Oct 2025 03:44:54 +0000
Message-ID: <452898.rc2442742985@nixpkgs.nixlore.dev>
In-Reply-To: <452898.rc2441786862@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev> <452898.rc2441786862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#discussion_r2442742985
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix

> I don't know nixpkgs preferences around squashing, please let me know if I'm squashing too much or not enough

Your separation is fine, I think.  However, I would use just two commits: one for fixing typo of `bpr` and one for everything else.  I think your first and third commits are doing the same thing, i.e., fixing the `or null` pattern. The similar commit messages of these two commits also indicates this.
