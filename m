From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 16:42:51 +0000
Message-ID: <528448.rc3364049448@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3364009767@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3364009767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364049448
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -74,13 +80,21 @@ let
>          '';
>          changelog =
>            {
> +            "prerelease" = "https://git.savannah.gnu.org/cgit/emacs.git/tree/etc/NEWS?h=emacs-31";

Ah, I wanted to generalize the `${rev}`, but I was afraid it would expand to `31.0.90` instead of just `31`. The `h` params is the branch name, `emacs-31` in this case.

And I've taken the URL from the [announcement](https://lists.gnu.org/archive/html/emacs-devel/2026-06/msg00118.html), which redirects to the one you propose. I assumed that they knew better, possibly a balanced URL?
