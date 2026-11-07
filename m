From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 09:47:38 +0000
Message-ID: <583977.rc4501171036@nixpkgs.nixlore.dev>
In-Reply-To: <583977.rc4501095763@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev> <583977.rc4501095763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#discussion_r4501171036
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix

Even if we know who is behind `emacs-mirror/emacs`, we still should not use it in Nixpkgs, because it syncs with upstream Emacs repo using `git://` protocol, which is not secure.
