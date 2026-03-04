From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] emacs: improve update-from-overlay.py
Date: Wed, 04 Mar 2026 14:48:23 +0000
Message-ID: <496276.rc2884219217@nixpkgs.nixlore.dev>
In-Reply-To: <496276.rc2884179962@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev> <496276.rc2884179962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276#discussion_r2884219217
X-GitHub-Login: jian-lin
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

black and ruff prefer double quote.  ruff can be configured to use single quote, but I do not have a preference so I just use the default.
