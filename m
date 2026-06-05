From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 17:37:02 +0000
Message-ID: <528448.rc3364341589@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3364009767@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3364009767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364341589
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

Ah, yes. Firefox renders the FormFeed `000C` character like that. Chromium/Chrome does not.
When fed to a printer, it will end the current page, and feed another. I would have sworn that many years ago, the terminal emulator I used on linux did honor those, doing a clear screen whenever it found one on the stream…
