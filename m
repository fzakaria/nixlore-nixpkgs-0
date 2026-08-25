From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Tue, 25 Aug 2026 05:05:35 +0000
Message-ID: <556299.rc3849720665@nixpkgs.nixlore.dev>
In-Reply-To: <556299.rc3849543550@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev> <556299.rc3849543550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#discussion_r3849720665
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

> Alternatively, we can use 31 in both places. The advantage is that we do not need to update the release note if we bump Emacs to 31.2 or 32.3 before 26.11.

I like this approach better. Less chance of providing incorrect information if we forget to update.
