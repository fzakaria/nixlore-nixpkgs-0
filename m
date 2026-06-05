From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 16:35:03 +0000
Message-ID: <528448.rc3364009767@nixpkgs.nixlore.dev>
In-Reply-To: <528448.patch.b95e7291f5f8@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.patch.b95e7291f5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364009767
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

```suggestion
            "prerelease" = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/tree/etc/NEWS?h=emacs-${rev}";
```
