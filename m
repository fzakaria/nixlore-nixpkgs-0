From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sat, 18 Oct 2025 09:03:59 +0000
Message-ID: <452898.rc2441865123@nixpkgs.nixlore.dev>
In-Reply-To: <452898.rc2441795692@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev> <452898.rc2441795692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#discussion_r2441865123
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix

 > However, in some cases (say we need to apply different overrides for more than two versions), the proposed approach does not work.

Ah, that makes sense.
