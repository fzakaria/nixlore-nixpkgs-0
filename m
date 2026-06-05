From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 17:26:43 +0000
Message-ID: <528448.rc3364278765@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3364009767@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3364009767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364278765
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -74,13 +80,21 @@ let
>          '';
>          changelog =
>            {
> +            "prerelease" = "https://git.savannah.gnu.org/cgit/emacs.git/tree/etc/NEWS?h=emacs-31";

Nice catch!

No strong opinion about /tree/ vs /plain/.  One thing I noticed is that /plain/ renders some funny unicode icon:

https://github.com/user-attachments/assets/168a942b-0f10-4ab8-a3f0-4e164b3810c0
