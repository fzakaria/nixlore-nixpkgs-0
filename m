From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] emacs: improve update-from-overlay.py
Date: Wed, 04 Mar 2026 14:41:31 +0000
Message-ID: <496276.rc2884179962@nixpkgs.nixlore.dev>
In-Reply-To: <496276.patch.555ae74a84d3@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev> <496276.patch.555ae74a84d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276#discussion_r2884179962
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -10,245 +14,256 @@
> [...]
>  import urllib.request
>  
> +
>  @dataclasses.dataclass
>  class EmacsOverlay:
> -    git_url : str = f'https://github.com/nix-community/emacs-overlay'
> -    raw_url : str = f'https://raw.githubusercontent.com/nix-community/emacs-overlay'
> +    git_url: str = "https://github.com/nix-community/emacs-overlay"

This particular decision of changing quote style is a bit strange to me.
I am more used to single-quoted strings instead of double ones; this was even a general recommendation, at least in my limited bubble in a couple decades ago :)

But this is not a problem at all.
