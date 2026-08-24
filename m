From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs31: 31.1-rc1 -> 31.1
Date: Mon, 24 Aug 2026 20:19:07 +0000
Message-ID: <556042.rc3847137386@nixpkgs.nixlore.dev>
In-Reply-To: <556042.patch.47a4ab7a9669@nixpkgs.nixlore.dev>
References: <556042@nixpkgs.nixlore.dev> <556042.patch.47a4ab7a9669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556042#discussion_r3847137386
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -16,6 +16,11 @@
>    +nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
>    ```
>  
> +- Emacs has been updated to 31.1.
> +  This introduces some backwards‐incompatible changes; see the NEWS for details.
> +  NEWS can be viewed from Emacs by typing `C-h n`, or by clicking `Help->Emacs News` from the menu bar.
> +  It can also be browsed [online](https://cgit.git.savannah.gnu.org/cgit/emacs.git/tree/etc/NEWS?h=emacs-31).

This is wrong, or misleading at least, since `emacs`, `emacs-nox` and friends still point to Emacs 30.
