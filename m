From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sat, 18 Oct 2025 08:24:26 +0000
Message-ID: <452898.rc2441795692@nixpkgs.nixlore.dev>
In-Reply-To: <452898.patch.17cb17c7009b@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev> <452898.patch.17cb17c7009b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#discussion_r2441795692
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix

> I haven't tried that approach: please let me know if that looks better and I'll confirm it works and add a commit.

IIRC, your proposed approach causes infinite recursion.

I do not have preference for these two styles.  However, in some cases (say we need to apply different overrides for more than two versions), the proposed approach does not work.
