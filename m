From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 02:02:39 +0000
Message-ID: <568020.rc4128874153@nixpkgs.nixlore.dev>
In-Reply-To: <568020.patch.15bb162662c8@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.patch.15bb162662c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4128874153
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix

A general suggestion:

Since we automatically generate all Emacs lisp pkgs of (Non-)GNU ELPA and MELPA in Nixpkgs, we try to minimize the number of manual packages.

Could you ask upstream if they will release this package to one of those ELPAs? If they will release it soon, we recommend waiting for that and not adding it as a manual package now. If that will take some time or will not happen, we can consider adding this manual package.

More info about adding packages to ELPAs:

- (Non)GNU ELPA: https://elpa.gnu.org/contributing.html
- MELPA: https://github.com/melpa/melpa#contributing
