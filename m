From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sat, 18 Oct 2025 08:21:11 +0000
Message-ID: <452898.rc2441786862@nixpkgs.nixlore.dev>
In-Reply-To: <452898.patch.17cb17c7009b@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev> <452898.patch.17cb17c7009b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#discussion_r2441786862
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix

`lib-override-helper.nix` and `elpa-common-overrides.nix` also have this `or null` pattern.  Could you also fix them?
