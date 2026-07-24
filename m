From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.ghostel: teach updateScript to update vendored zig deps
Date: Fri, 24 Jul 2026 14:03:20 +0000
Message-ID: <544551.c5070702090@nixpkgs.nixlore.dev>
In-Reply-To: <544551@nixpkgs.nixlore.dev>
References: <544551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544551#issuecomment-5070702090
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samestep I kindly request you not to post _empty_ report like [this][1] to Emacs lisp package (things like `emacsPackages.foo` and `emacs.pkgs.foo`) PRs.

`nixpkgs-review` ignores Emacs lisp packages because they are not built on hydra.nixos.org.  So without special treatment (`--additional-package` and friends), `nixpkgs-review` always generates an empty report for Emacs lisp packages.  These empty reports are of no value and are just noise.

I do not know your tool, but maybe it has a similar issue.

[1]: https://github.com/NixOS/nixpkgs/pull/544551#issuecomment-5050647630
