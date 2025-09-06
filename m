From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.4 -> 30.2
Date: Sat, 06 Sep 2025 14:22:13 +0000
Message-ID: <440245.rc2327525457@nixpkgs.nixlore.dev>
In-Reply-To: <440245.patch.0919966ec74f@nixpkgs.nixlore.dev>
References: <440245@nixpkgs.nixlore.dev> <440245.patch.0919966ec74f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440245#discussion_r2327525457
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -68,13 +68,14 @@ let
> [...]
> +          tailored for macOS. Moved to a fork of the latter starting with emacs v30 as the
> +          original project seems to be currently dormant.
>          '';
>          changelog =
>            {
>              "mainline" = "https://www.gnu.org/savannah-checkouts/gnu/emacs/news/NEWS.${version}";
> -            "macport" = "https://bitbucket.org/mituharu/emacs-mac/raw/${rev}/NEWS-mac";
> +            "macport" = "https://github.com/jdtsmith/emacs-mac/blob/emacs-mac-30_1_exp/NEWS-mac";

Would be ideal to keep this tied to the version.
