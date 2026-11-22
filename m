From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-tcl: 0-unstable-2026-08-05 -> 0-unstable-2026-11-09
Date: Sun, 22 Nov 2026 00:08:57 +0000
Message-ID: <591015.c7071347828@nixpkgs.nixlore.dev>
In-Reply-To: <591015@nixpkgs.nixlore.dev>
References: <591015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591015#issuecomment-7071347828
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591015`
Commit: [`528a1261240f631550b790e0a8cee94ea7987e47`](https://github.com/NixOS/nixpkgs/commit/528a1261240f631550b790e0a8cee94ea7987e47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/528a1261240f631550b790e0a8cee94ea7987e47..pull/591015/head))
Merge: [`1a980f714036d0788df37635fbf0ed99f2690f7d`](https://github.com/NixOS/nixpkgs/commit/1a980f714036d0788df37635fbf0ed99f2690f7d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44963675267/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jgznq17fr64fxnmn3nzznaxc6wwvrx96-tree-sitter-tcl-0-unstable-2026-11-09 \
  /nix/store/jf05a1zif3drf38d4036djn1w42i4rcj-steelix-0-unstable-2026-10-22 \
  /nix/store/y9iry71acj3qnps2zhdv5a1j10wf0lgj-python3.13-tree-sitter-tcl-0+unstable20261109 \
  /nix/store/qwni6c6wff7lbfv62bwdjqmnn22r192d-evil-helix-20250915 \
  /nix/store/kn7x2hcryd1qkn4kvrpfaq4x1n2b7wc0-python3.14-tree-sitter-tcl-0+unstable20261109-dist \
  /nix/store/kkiqv7bgjj1hb7ksw2s8g8bym1bjchyf-diffsitter-0.8.4 \
  /nix/store/lf9iiibdzqfi158ccsildpdhq4zyp6xb-helix-25.07.1 \
  /nix/store/g08f5j35dg429h7j2bncppj08a4s973j-python3.13-tree-sitter-tcl-0+unstable20261109-dist \
  /nix/store/w2hy1n1nnrq6pn6a2bpx8dzflch8slpp-python3.14-tree-sitter-tcl-0+unstable20261109
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwwr8qkjnqhl454478hahl9rmiyw6j64-python3.14-tree-sitter-tcl-0+unstable20261109-dist \
  /nix/store/1254w5z425272ggwij92fk5gfcd1qmk5-helix-25.07.1 \
  /nix/store/f4bfwqryx5m5vgn23z5c9q02w3sjijyx-python3.13-tree-sitter-tcl-0+unstable20261109-dist \
  /nix/store/m14ziyy7xv094s8sy14k8risdgprlw7f-evil-helix-20250915 \
  /nix/store/9xkv2pq6pandsiy2qdwklb2fxxkxq63m-steelix-0-unstable-2026-10-22 \
  /nix/store/lm8q426hcin292dxa0gykkr0fcraddkz-diffsitter-0.8.4 \
  /nix/store/znjw31lzacs647jjy58jqm5asx97aznq-python3.14-tree-sitter-tcl-0+unstable20261109 \
  /nix/store/844w68dcaq73sn52c4q7pn8l58pmkrwk-python3.13-tree-sitter-tcl-0+unstable20261109 \
  /nix/store/000m89q3hz32y7qbzw69vn1ik6m9hkaf-tree-sitter-tcl-0-unstable-2026-11-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kz1f3rmfn6sr2zmrsi5z4zf8ijrqr1mz-helix-25.07.1 \
  /nix/store/1zdx2pcm32jcn80j71iba1wkkqaa7aid-python3.14-tree-sitter-tcl-0+unstable20261109-dist \
  /nix/store/pyq5s44sy0shvzbgg98hsqz04x3b2nb6-steelix-0-unstable-2026-10-22 \
  /nix/store/yzmcvnyvcrynqyc4k8g5j8kcg8r7sgyj-evil-helix-20250915 \
  /nix/store/dlnn7jrms3s99kkpx584xldh7k8gfc43-python3.13-tree-sitter-tcl-0+unstable20261109 \
  /nix/store/fm052gx5ivfvdrpp9blz374rmgjgwg7x-tree-sitter-tcl-0-unstable-2026-11-09 \
  /nix/store/al63anznln4z6vcxfy4smbl94bm0pafs-diffsitter-0.8.4 \
  /nix/store/9ab88d7ba2irlxjkp6g0p11x8fi0gf95-python3.13-tree-sitter-tcl-0+unstable20261109-dist \
  /nix/store/v970pyf8g1c7dhjy0zlphbqyqgmy4261-python3.14-tree-sitter-tcl-0+unstable20261109
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-tcl
- python313Packages.tree-sitter-grammars.tree-sitter-tcl
- python314Packages.tree-sitter-grammars.tree-sitter-tcl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-tcl
- python313Packages.tree-sitter-grammars.tree-sitter-tcl
- python314Packages.tree-sitter-grammars.tree-sitter-tcl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-tcl
- python314Packages.tree-sitter-grammars.tree-sitter-tcl
- steelix
- tree-sitter-grammars.tree-sitter-tcl
