From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 16:47:36 +0000
Message-ID: <528448.rc3364078819@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3364009767@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3364009767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364078819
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

> Besides branch name, tag also works. I have verified that. (It takes a while to load the web page though 😅)

Noice! Yes, quite laggy sometimes. Like today :D
