From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "emacs: disable native compilation on Darwin"
Date: Tue, 15 Jul 2025 20:25:07 +0000
Message-ID: <425558.rc2208586879@nixpkgs.nixlore.dev>
In-Reply-To: <425558.patch.740a526cf5b7@nixpkgs.nixlore.dev>
References: <425558@nixpkgs.nixlore.dev> <425558.patch.740a526cf5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425558#discussion_r2208586879
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

I am not a darwin user and know nothing about this system.

Two facts that confuse me:
1. `nix run github:nixos/nixpkgs/a421ac6595024edcfbb1ef950a3712b89161c359#emacs -- -nw` works for me on a aarch64-darwin system.
2. The fact that Emacs builds on hydra means hydra also does not have the duplicated RPATH issue.
