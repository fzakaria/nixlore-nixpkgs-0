From: "what-the-functor" <what-the-functor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "emacs: disable native compilation on Darwin"
Date: Sat, 19 Jul 2025 17:10:32 +0000
Message-ID: <425558.rc2217377537@nixpkgs.nixlore.dev>
In-Reply-To: <425558.rc2208586879@nixpkgs.nixlore.dev>
References: <425558@nixpkgs.nixlore.dev> <425558.rc2208586879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425558#discussion_r2217377537
X-GitHub-Login: what-the-functor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

> ```shell
> λ nix run github:nixos/nixpkgs/a421ac6595024edcfbb1ef950a3712b89161c359#emacs -- --script /dev/stdin <<<'(message "%s" system-configuration-features)'
> 
> LANG=en_US@rg=itzzzz.UTF-8 cannot be used, using en_US.UTF-8 instead.
> ACL GLIB GMP GNUTLS JPEG LIBXML2 MODULES NATIVE_COMP NOTIFY KQUEUE NS PDUMPER PNG RSVG SQLITE3 THREADS TIFF TOOLKIT_SCROLL_BARS TREE_SITTER WEBP XIM ZLIB
> ```
I have the same result
