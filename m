From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .gitattributes: update lock file attributes
Date: Fri, 01 May 2026 11:21:53 +0000
Message-ID: <515379.c4359055594@nixpkgs.nixlore.dev>
In-Reply-To: <515379@nixpkgs.nixlore.dev>
References: <515379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515379#issuecomment-4359055594
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- In https://github.com/NixOS/nixpkgs/issues/513818, i noted a list of sets that are generated, which could be used to reference in the `.gitattribute` (for their respective generated files)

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
