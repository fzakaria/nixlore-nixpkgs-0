From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 04:59:35 +0000
Message-ID: <568020.rc4129784247@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4128874153@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4128874153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4129784247
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix

Skimming through their issue tracker, I find these two related ones:

- https://github.com/Macaulay2/M2-emacs/pull/88
- https://github.com/melpa/melpa/pull/9788

Like you said, they do not plan to add this package to MELPA due to package naming issues.  Let's add it as a manual Emacs lisp package to Nixpkgs, then.

I'll mark this thread as resolved.
