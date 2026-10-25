From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-rshtml: 0.1.6 -> 0.1.7
Date: Sun, 25 Oct 2026 02:28:22 +0000
Message-ID: <576071.c6392458166@nixpkgs.nixlore.dev>
In-Reply-To: <576071@nixpkgs.nixlore.dev>
References: <576071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576071#issuecomment-6392458166
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576071`
Commit: [`88063c141397d487c398b882a880dc84302acc5c`](https://github.com/NixOS/nixpkgs/commit/88063c141397d487c398b882a880dc84302acc5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88063c141397d487c398b882a880dc84302acc5c..pull/576071/head))
Merge: [`4a7fd05f72cdb10d912e2ae7644e7b8b4cdcfeb2`](https://github.com/NixOS/nixpkgs/commit/4a7fd05f72cdb10d912e2ae7644e7b8b4cdcfeb2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40153495045/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1y7h0fahmhidvcfrvcrxrrj7acbyfxn8-python3.13-tree-sitter-rshtml-0.1.7 \
  /nix/store/g5xayzdk5g55fbavld6g2b9qmsbq10c6-python3.13-tree-sitter-rshtml-0.1.7-dist \
  /nix/store/074ap2sdqkk0sqaw838nfq6as2mhn7mr-python3.14-tree-sitter-rshtml-0.1.7-dist \
  /nix/store/s9gg3mz69xgqvvg4jhlv59fdxghd9k1p-tree-sitter-rshtml-0.1.7 \
  /nix/store/jpvfp2gjv65z3vdz219hr1994pmil90f-steelix-0-unstable-2026-10-18 \
  /nix/store/d75ljwjrh24i5d1114rrifkyjrgk6bjb-python3.14-tree-sitter-rshtml-0.1.7 \
  /nix/store/k4ln1xvpg2152n6di2cxlz9zf858b1dg-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64pwrsn3ny73hhb3zy3srvzb8immvqlv-python3.13-tree-sitter-rshtml-0.1.7 \
  /nix/store/97asq3996773ha3jnkk733r445mgz518-steelix-0-unstable-2026-10-18 \
  /nix/store/q0wns944p15wj96davjn59z0fqcv6c0f-python3.13-tree-sitter-rshtml-0.1.7-dist \
  /nix/store/vr8fv50r0gp48iyp5dyzc8a2gcin6qyg-diffsitter-0.8.4 \
  /nix/store/bsb49hdzqph335fpkr0f0b5gkbn6z0sc-python3.14-tree-sitter-rshtml-0.1.7 \
  /nix/store/dc3j5k69mxxrl1h2v72zj54lxar94j49-python3.14-tree-sitter-rshtml-0.1.7-dist \
  /nix/store/8zn3pblsn2jybdk94zy3q46vv114pdzl-tree-sitter-rshtml-0.1.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/idla4sx4jyzi8x44pwrqa05rx0ifc4ay-steelix-0-unstable-2026-10-18 \
  /nix/store/ra6ijsz07fmqvskivvihggdwp2whkv4v-python3.13-tree-sitter-rshtml-0.1.7 \
  /nix/store/sdn7f62qgkajx4ryqsd2fd554njpqcmk-diffsitter-0.8.4 \
  /nix/store/1kv6bway7q5vx24w4hngizhax37i3zvs-python3.14-tree-sitter-rshtml-0.1.7 \
  /nix/store/nhcrivkif23q0dzgl0g84h3jiiq6sw9b-tree-sitter-rshtml-0.1.7 \
  /nix/store/k5hr6qrmpk922scds0wll7wjqzr5m4nw-python3.14-tree-sitter-rshtml-0.1.7-dist \
  /nix/store/4kza9iphrgqx3k78jy68lzxqhblaibac-python3.13-tree-sitter-rshtml-0.1.7-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-rshtml
- python313Packages.tree-sitter-grammars.tree-sitter-rshtml
- python314Packages.tree-sitter-grammars.tree-sitter-rshtml

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-rshtml
- python313Packages.tree-sitter-grammars.tree-sitter-rshtml
- python314Packages.tree-sitter-grammars.tree-sitter-rshtml

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-rshtml
- python314Packages.tree-sitter-grammars.tree-sitter-rshtml
- steelix
- tree-sitter-grammars.tree-sitter-rshtml
