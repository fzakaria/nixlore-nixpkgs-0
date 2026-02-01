From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Sun, 01 Feb 2026 13:02:34 +0000
Message-ID: <481563.r3735703669@nixpkgs.nixlore.dev>
In-Reply-To: <481563@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#pullrequestreview-3735703669
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not a Darwin user, but looks clean to me.

Non-blocking:

1. How this patchset interacts with `noGui`? 

    If I am not wrong, this patchset touches graphical APIs more than other things, then it looks orthogonal to a noGui build (in the sense the patches will not affect noGui builds when applied).
On the other hand, it looks silly to apply graphical patches to a non-graphical product.
Further, currently the code does not allow a "macport+nogui" build, so it makes sense to me to block noGui for emacs-plus builds.

2. Does it deserve a different `pname`? https://github.com/NixOS/nixpkgs/blob/a32aa4e06ce43fa7f59e217fafa033f50a1e30e9/pkgs/applications/editors/emacs/make-emacs.nix#L147-L160

Reviewed-by: AndersonTorres <AndersonTorres@users.noreply.github.com>
