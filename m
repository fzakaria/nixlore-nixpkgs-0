From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-erlang: 0.1.0 -> 0.21.0
Date: Tue, 20 Oct 2026 04:04:03 +0000
Message-ID: <575012.c6283099499@nixpkgs.nixlore.dev>
In-Reply-To: <575012@nixpkgs.nixlore.dev>
References: <575012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575012#issuecomment-6283099499
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575012`
Commit: [`1649b1fd36acf0a7727f4ff20a888e7501a473ec`](https://github.com/NixOS/nixpkgs/commit/1649b1fd36acf0a7727f4ff20a888e7501a473ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1649b1fd36acf0a7727f4ff20a888e7501a473ec..pull/575012/head))
Merge: [`df6a2fc273f1b910b8750e27c8a9cd5a4079ec88`](https://github.com/NixOS/nixpkgs/commit/df6a2fc273f1b910b8750e27c8a9cd5a4079ec88)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39365912316/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2sqvjzki3jf5q6vvwbmzbmjgc8q1kxh-evil-helix-20250915 \
  /nix/store/5j8fbjrfy3zy8y8gswkrgqyhq5rx1am6-helix-25.07.1 \
  /nix/store/y9xnpdns30f6cff352m3cv1f3vqhyss5-python3.14-tree-sitter-erlang-0.21.0 \
  /nix/store/q8gm89p8i49pzvkpymd6ahx0wrdzq3l7-python3.13-tree-sitter-erlang-0.21.0-dist \
  /nix/store/n10hixy1xhw2kwcnkqcmd2virv2prs8i-python3.14-tree-sitter-erlang-0.21.0-dist \
  /nix/store/4xlc642vxs1n4wyjqzskvffwqfvv5xi6-steelix-0-unstable-2026-10-18 \
  /nix/store/23py25lv9xbbqipzmxbnmwds2srl0hdz-tree-sitter-erlang-0.21.0 \
  /nix/store/k5hkrzrz01rvw358vyyn74rrslac79z3-python3.13-tree-sitter-erlang-0.21.0 \
  /nix/store/gqwysv8a6a05wnskpwirjckxl3j7nw5i-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/siszmvd34b6iqw7w73ymxjjvsczk2b75-python3.13-tree-sitter-erlang-0.21.0-dist \
  /nix/store/wbc9d6hbyadpa8i1siwgy24w5qzvz7bz-python3.14-tree-sitter-erlang-0.21.0-dist \
  /nix/store/8bfrf67l8mav3qk0nrv849m9klgrn117-python3.14-tree-sitter-erlang-0.21.0 \
  /nix/store/hpf3ghzcswnk86m5mh4zxjsr8fjbgqir-steelix-0-unstable-2026-10-18 \
  /nix/store/ypidiiqwx82lzdz7il4k6wvmhakl37rb-diffsitter-0.8.4 \
  /nix/store/k9bfcr8sils8lsm8sd903307424zz24c-evil-helix-20250915 \
  /nix/store/b8hnfbv22jnr01zyf7rdhaf7bgf7ir6w-helix-25.07.1 \
  /nix/store/a49di22pf9gi7zjhls2g736vwh1da176-tree-sitter-erlang-0.21.0 \
  /nix/store/qc78j2jv00wprvmkdppp551xr5f7dk1s-python3.13-tree-sitter-erlang-0.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rj2f6mf132qrrw35zvjc01nmcsqqjkx9-python3.14-tree-sitter-erlang-0.21.0-dist \
  /nix/store/hkcnik96qcmyccmsq1kpkxfnymbmdqp0-python3.13-tree-sitter-erlang-0.21.0-dist \
  /nix/store/xszfb4j31rwg23xlbhyz3z2ygx2vqynx-python3.13-tree-sitter-erlang-0.21.0 \
  /nix/store/ldkvvln881ryhf3icjzlvfzrx2rhilyr-helix-25.07.1 \
  /nix/store/z321wp9r576yfyycaja2dv30j5mrj5z9-steelix-0-unstable-2026-10-18 \
  /nix/store/qhkdmqr15mcdicf3rgvm87nb66kh5in5-evil-helix-20250915 \
  /nix/store/bb54908bgsz69mxpv029jz5r1158pn4d-python3.14-tree-sitter-erlang-0.21.0 \
  /nix/store/y5jk0jpp8rjnlkxn449zaknad9nmhf1z-diffsitter-0.8.4 \
  /nix/store/vcw0psqv4rkayj4kw0hv81fa5fjd0ak0-tree-sitter-erlang-0.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- helix
- evil-helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-erlang
- python314Packages.tree-sitter-grammars.tree-sitter-erlang
- python313Packages.tree-sitter-grammars.tree-sitter-erlang

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-erlang
- python313Packages.tree-sitter-grammars.tree-sitter-erlang
- python314Packages.tree-sitter-grammars.tree-sitter-erlang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-erlang
- python314Packages.tree-sitter-grammars.tree-sitter-erlang
- steelix
- tree-sitter-grammars.tree-sitter-erlang
