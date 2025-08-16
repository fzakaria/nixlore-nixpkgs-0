From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eglot-booster: init at 0-unstable-2025-07-16
Date: Sat, 16 Aug 2025 02:27:39 +0000
Message-ID: <434002.rc2280144653@nixpkgs.nixlore.dev>
In-Reply-To: <434002.patch.1b3bdd450f65@nixpkgs.nixlore.dev>
References: <434002@nixpkgs.nixlore.dev> <434002.patch.1b3bdd450f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434002#discussion_r2280144653
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix

Optionally, we can patch this package to help it find the `emacs-lsp-booster` executable.

Here is an [example](https://github.com/NixOS/nixpkgs/blob/32dff86228b56e2ab808c35d24a42e7f42a9bad5/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix#L27-L29).

This is just a suggestion.  Feel free to ignore it or do it in a future PR.
