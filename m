From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set `meta.generated` for packages that are managed by scripts
Date: Fri, 01 May 2026 11:48:54 +0000
Message-ID: <513818.c4359136017@nixpkgs.nixlore.dev>
In-Reply-To: <513818@nixpkgs.nixlore.dev>
References: <513818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513818#issuecomment-4359136017
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related, some large files (>500k) that might be candidates for `linguist-generated` in `.gitattributes` (as noted in #515379):

- `pkgs/applications/editors/vim/plugins/generated.nix`
- `pkgs/desktops/gnome/extensions/extensions.json`
- `pkgs/development/lisp-modules/imported.nix`
- `pkgs/by-name/ty/typst/typst-packages-from-universe.toml`
- `pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix`
- `pkgs/tools/typesetting/tex/texlive/tlpdb.nix`
- `pkgs/development/mobile/androidenv/repo.json`
- `pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json`
- `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml`

(haven't checked all of these yet)
