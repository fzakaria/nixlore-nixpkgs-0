From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: load the early-default library after early-init.el
Date: Mon, 29 Jun 2026 00:48:01 +0000
Message-ID: <536492.rc3488820635@nixpkgs.nixlore.dev>
In-Reply-To: <536492.patch.48dfaae2acc6@nixpkgs.nixlore.dev>
References: <536492@nixpkgs.nixlore.dev> <536492.patch.48dfaae2acc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536492#discussion_r3488820635
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/load-the-early-default-library-after-early-init.el.patch b/pkgs/applications/editors/emacs/load-the-early-default-library-after-early-init.el.patch

Containing changes of manuals in this patch can make it more likely to fail to apply, for in-tree Emacsen and out-of-tree Emacsen such as emacs-overlay.
