From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: load the early-default library after early-init.el
Date: Mon, 29 Jun 2026 06:59:02 +0000
Message-ID: <536492.rc3489829404@nixpkgs.nixlore.dev>
In-Reply-To: <536492.patch.48dfaae2acc6@nixpkgs.nixlore.dev>
References: <536492@nixpkgs.nixlore.dev> <536492.patch.48dfaae2acc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536492#discussion_r3489829404
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/load-the-early-default-library-after-early-init.el.patch b/pkgs/applications/editors/emacs/load-the-early-default-library-after-early-init.el.patch
> @@ -0,0 +1,140 @@
> [...]
> + optional Emacs Lisp package that has been installed.  @xref{Packaging
> +@@ -358,7 +365,8 @@ Do not initialize any display; just start a server.
> +
> + @item --no-init-file
> + @itemx -q
> +-Do not load either the init file, or the @file{default} library.
> ++Do not load either the init file, or the @file{default} and
> ++@file{early-default} library.

```suggestion
+@file{early-default} libraries.
```
Matching the fact that two libraries are mentioned.
