From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Thu, 26 Feb 2026 08:53:59 +0000
Message-ID: <473079.rc2857769698@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2857769698
X-GitHub-Login: jian-lin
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

```suggestion
    git_url: str = f'https://github.com/nix-community/emacs-overlay'
```

this applies to many places

https://docs.python.org/3/library/dataclasses.html

> The member variables to use in these generated methods are defined using [PEP 526](https://peps.python.org/pep-0526/) type annotations.
