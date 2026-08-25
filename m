From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Tue, 25 Aug 2026 04:23:18 +0000
Message-ID: <556299.rc3849546230@nixpkgs.nixlore.dev>
In-Reply-To: <556299.patch.b4dc1e199d1b@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev> <556299.patch.b4dc1e199d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#discussion_r3849546230
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8449,9 +8459,9 @@ with pkgs;
> [...]
>    emacs-macport = emacs30-macport;
> -  emacs = emacs30;
> -  emacs-gtk = emacs30-gtk3;
> -  emacs-nox = emacs30-nox;
> +  emacs = emacs31;
> +  emacs-gtk = emacs31-gtk3;
> +  emacs-nox = emacs31-nox;
>    emacs-pgtk = emacs30-pgtk;

I guess you forgot to bump `emacs-pgtk`.
