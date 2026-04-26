From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set `meta.generated` for packages that are managed by scripts
Date: Sun, 26 Apr 2026 23:24:56 +0000
Message-ID: <513818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513818
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be useful to filter-out all the generated packages from treewide scripts.

- List based on https://github.com/NixOS/nixpkgs/issues/484418:
  - `rPackages`
  - `haskellPackages`
  - `emacsPackages.{melpa,elpaDevel,nongnu,nongnuDevel}Packages`
  - `sbclPackages`
  - `texlive` (mostly)
  - `typstPackages`
  - `vimPlugins`
  - `gnome{38,4{0,1,2,3,4,5,6,7,8,9}}Extensions`
  - `chickenPackages.chickenEggs`
  - `rubyPackages`
  - `akkuPackages`
  - `vimPlugins.nvim-treesitter-legacy-parsers`
  - `vimPlugins.nvim-treesitter-parsers`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513818
