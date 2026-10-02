From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.majutsu: 0.6.0-unstable-2026-07-23 -> 2026-09-14
Date: Fri, 02 Oct 2026 10:11:49 +0000
Message-ID: <569381.rc4164802785@nixpkgs.nixlore.dev>
In-Reply-To: <569381.patch.c5208ecc9e07@nixpkgs.nixlore.dev>
References: <569381@nixpkgs.nixlore.dev> <569381.patch.c5208ecc9e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569381#discussion_r4164802785
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix

Thanks for your contribution.

> Not sure why nix-update is not working. And when testing manually I ran into trouble with nix-update dep nixpkgs-review failed it's version check because it expected a normal version but got an unstable version descriptor..

`updateScript` works for me: `nix-shell maintainers/scripts/update.nix --arg skip-prompt true --argstr package emacs.pkgs.majutsu`.

> emacsPackages.majutsu: 0.6.0-unstable-2026-07-23 -> 2026-09-14

Commit message should be `emacsPackages.majutsu: 0.6.0-unstable-2026-07-23 -> 0.6.0-unstable-2026-09-14`.

> - [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.

In case you forgot to tick it, just to confirm, have you done any testing?
