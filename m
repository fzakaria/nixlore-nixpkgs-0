From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{pyheif, heif-image-plugin}: drop
Date: Sat, 20 Sep 2025 00:27:00 +0000
Message-ID: <443260.rc2364900793@nixpkgs.nixlore.dev>
In-Reply-To: <443260.rc2364502025@nixpkgs.nixlore.dev>
References: <443260@nixpkgs.nixlore.dev> <443260.rc2364502025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443260#discussion_r2364900793
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -175,6 +175,10 @@
>    NEWS can be viewed from Emacs by typing `C-h n`, or by clicking `Help->Emacs News` from the menu bar.
>    It can also be browsed [online](https://git.savannah.gnu.org/cgit/emacs.git/tree/etc/NEWS?h=emacs-30).
>  
> +- `heif-image-plugin` has been dropped due to lack of upstream maintenance and breakage. Use `pillow-heif` instead.
> +
> +- `pyheif` has been dropped due to lack of upstream maintenance and breakage. Use `pillow-heif` instead.

fair, let me fix that
