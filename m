From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add missing meta.homepage with source git repository
Date: Sun, 26 Apr 2026 02:28:09 +0000
Message-ID: <512901.c4321086422@nixpkgs.nixlore.dev>
In-Reply-To: <512901@nixpkgs.nixlore.dev>
References: <512901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512901#issuecomment-4321086422
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of these are trivial changes, made by the script and then inserting the homepage where the package lives.

Here is the list of the 13 out of 399 packages with a `src.gitRepoUrl` but no homepage set in this PR:

   `output.json`
```json
[
  {
    "name": "akkuPackages.akku",
    "position": "pkgs/tools/package-management/akku/default.nix:86",
    "repoUrl": "https://gitlab.com/akkuscm/akku"
  },
  {
    "name": "ffmpeg-livepeer",
    "position": "pkgs/development/libraries/ffmpeg/generic.nix:431",
    "repoUrl": "https://github.com/livepeer/FFmpeg"
  },
  {
    "name": "python313Packages.monosat",
    "position": "pkgs/by-name/mo/monosat/package.nix:98",
    "repoUrl": "https://github.com/sambayless/monosat"
  },
  {
    "name": "python313Packages.ua-parser-builtins",
    "position": "pkgs/development/python-modules/ua-parser-builtins/default.nix:11",
    "repoUrl": "https://github.com/ua-parser/uap-python"
  },
  {
    "name": "python314Packages.monosat",
    "position": "pkgs/by-name/mo/monosat/package.nix:98",
    "repoUrl": "https://github.com/sambayless/monosat"
  },
  {
    "name": "python314Packages.ua-parser-builtins",
    "position": "pkgs/development/python-modules/ua-parser-builtins/default.nix:11",
    "repoUrl": "https://github.com/ua-parser/uap-python"
  },
  {
    "name": "srht-gen-oauth-tok",
    "position": "pkgs/by-name/sr/srht-gen-oauth-tok/package.nix:36",
    "repoUrl": "https://git.entropic.network/~nessdoor/srht-gen-oauth-tok"
  },
  {
    "name": "vim-darwin",
    "position": "pkgs/applications/editors/vim/full.nix:92",
    "repoUrl": "https://github.com/vim/vim"
  },
  {
    "name": "vimPlugins.fzf-wrapper",
    "position": "pkgs/applications/editors/vim/plugins/non-generated/fzf-wrapper/default.nix:9",
    "repoUrl": "https://github.com/junegunn/fzf"
  },
  {
    "name": "vimPlugins.fzfWrapper",
    "position": "pkgs/applications/editors/vim/plugins/non-generated/fzf-wrapper/default.nix:9",
    "repoUrl": "https://github.com/junegunn/fzf"
  },
  {
    "name": "vimPlugins.meson",
    "position": "pkgs/applications/editors/vim/plugins/non-generated/meson/default.nix:7",
    "repoUrl": "https://github.com/mesonbuild/meson"
  },
  {
    "name": "vimPlugins.tup",
    "position": "pkgs/applications/editors/vim/plugins/non-generated/tup/default.nix:13",
    "repoUrl": "https://github.com/gittup/tup"
  },
  {
    "name": "xml-tooling-c",
    "position": "pkgs/by-name/xm/xml-tooling-c/package.nix:48",
    "repoUrl": "https://git.shibboleth.net/git/cpp-xmltooling"
  }
]
```
Will not do in this PR:
- [ ] `akkuPackages.akku`
- [ ] `ffmpeg-livepeer`
- [x] `python313Packages.monosat`: fixed in #513814
- [x] `python314Packages.monosat`: fixed in #513814
- [x] `python313Packages.ua-parser-builtins`: fixed in #513814
- [x] `python314Packages.ua-parser-builtins`: fixed in #513814
- [ ] `srht-gen-oauth-tok`
- [x] `vim-darwin`: fixed in #513814
- [x] `vimPlugins.fzf-wrapper`: fixed in #513814
- [x] `vimPlugins.fzfWrapper`: fixed in #513814
- [x] `vimPlugins.meson`: fixed in #513814
- [x] `vimPlugins.tup`: fixed in #513814
- [ ] `xml-tooling-c`
