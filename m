From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs31: 31.1-rc1 -> 31.1
Date: Mon, 24 Aug 2026 21:32:09 +0000
Message-ID: <556042.rc3847641498@nixpkgs.nixlore.dev>
In-Reply-To: <556042.rc3847137386@nixpkgs.nixlore.dev>
References: <556042@nixpkgs.nixlore.dev> <556042.rc3847137386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556042#discussion_r3847641498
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

IMHO, this release note belongs to a commit bumping `pkgs.emacs` and friends, not a pull request bumping `pkgs.emacs31` and friends.
