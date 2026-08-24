From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs31: 31.1-rc1 -> 31.1
Date: Mon, 24 Aug 2026 21:13:52 +0000
Message-ID: <556042.rc3847524941@nixpkgs.nixlore.dev>
In-Reply-To: <556042.rc3847137386@nixpkgs.nixlore.dev>
References: <556042@nixpkgs.nixlore.dev> <556042.rc3847137386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556042#discussion_r3847524941
X-GitHub-Login: panchoh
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

Yes, I understand that this is incorrect, and will be fixed in a follow-up PR when the top level emacs attributes are set to emacs31 versions.

But even if it is not transactionally correct, we can get the final Emacs 31.1 release out there by merging soon, and fixing the inconsistency later. That was my thinking.
