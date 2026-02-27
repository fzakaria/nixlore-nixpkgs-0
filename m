From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Fri, 27 Feb 2026 23:21:06 +0000
Message-ID: <473079.rc2866606067@nixpkgs.nixlore.dev>
In-Reply-To: <473079.rc2857769698@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.rc2857769698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2866606067
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,243 @@
> [...]
> +import shutil
> +import subprocess
> +import sys
> +import urllib.request
> +
> +@dataclasses.dataclass
> +class EmacsOverlay:
> +    git_url = f'https://github.com/nix-community/emacs-overlay'

Well, I think I have typed everything now.
