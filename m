From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Sat, 03 Jan 2026 23:18:12 +0000
Message-ID: <473079.rc2659205580@nixpkgs.nixlore.dev>
In-Reply-To: <473079.rc2642153646@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.rc2642153646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2659205580
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,102 @@
> [...]
> +import shutil
> +import subprocess
> +import sys
> +import urllib
> +
> +# External Dependencies:
> +import github
> +import pygit2

Well, I just searched and found three possibilities in Nixpkgs:

- pygit2
- gitpython
- dulwich

The tutorial of pygit2 was good enough to play and I followed it - and here we are :]
The one on gitpython looked confusing.
I pondered dulwich, but it soft-depends on Rust.
