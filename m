From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{pyheif, heif-image-plugin}: drop
Date: Fri, 19 Sep 2025 20:49:44 +0000
Message-ID: <443260.rc2364502025@nixpkgs.nixlore.dev>
In-Reply-To: <443260.patch.c104adb7daa4@nixpkgs.nixlore.dev>
References: <443260@nixpkgs.nixlore.dev> <443260.patch.c104adb7daa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443260#discussion_r2364502025
X-GitHub-Login: dotlambda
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

```suggestion
- `python3Packages.heif-image-plugin` has been dropped due to lack of upstream maintenance and breakage. Use `pillow-heif` instead.

- `python3Packages.pyheif` has been dropped due to lack of upstream maintenance and breakage. Use `pillow-heif` instead.
```
but I don't think these are needed given the lines in `python-aliases.nix`
