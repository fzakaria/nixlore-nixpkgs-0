From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypika: 0.50.0 -> 0.51.1
Date: Sat, 31 Oct 2026 12:07:34 +0000
Message-ID: <495814.c6543157409@nixpkgs.nixlore.dev>
In-Reply-To: <495814@nixpkgs.nixlore.dev>
References: <495814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495814#issuecomment-6543157409
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 495814 --eval local`
Commit: [`12788b98c6e9afa66a776068f7f330d9e22cb3ac`](https://github.com/NixOS/nixpkgs/commit/12788b98c6e9afa66a776068f7f330d9e22cb3ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12788b98c6e9afa66a776068f7f330d9e22cb3ac..pull/495814/head))
Merge: [`bcc14da196ec2931ef8b2dd182af6bde53eb1ca6`](https://github.com/NixOS/nixpkgs/commit/bcc14da196ec2931ef8b2dd182af6bde53eb1ca6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41195135287/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8jwr6ff0jbm2yrshf7c08nk6hd80w7fg-python3.14-pypika-0.51.1 \
  /nix/store/hsabq3j9k3d1nkcfmdzzplbbvvg9izdp-python3.13-pypika-0.51.1-dist \
  /nix/store/sm29l59v8dqb6s95hb8x6fq9hsmjaxi6-python3.14-pypika-0.51.1-dist \
  /nix/store/ggv82k3j6qqiyw2am1m8xfmqm9hxnz2m-python3.13-pypika-0.51.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/msx9dsfwijyb48vp1kmknc5n63kf53bl-python3.13-pypika-0.51.1 \
  /nix/store/2mm3b4bfx35j1vjl39cm2s09lv7lj80n-python3.14-pypika-0.51.1 \
  /nix/store/9w1w9i895yq7938hjj2lxz7bwxhnpllg-python3.13-pypika-0.51.1-dist \
  /nix/store/f3r15mmsnhvxdd0hfzazdvy3v9msic7x-python3.14-pypika-0.51.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fj6m916pkw662vy9wdanfaadbpjmp4xj-python3.13-pypika-0.51.1-dist \
  /nix/store/91g5rbcy5cwy29ydlqw3cjhsncx7lzjh-python3.14-pypika-0.51.1 \
  /nix/store/w48afrcf38rd9d6shwbnj7pbaw1fijj6-python3.13-pypika-0.51.1 \
  /nix/store/ig7wg5li99kky14fp39x7ld264l2c3h3-python3.14-pypika-0.51.1-dist
```
---
### `x86_64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- python313Packages.chromadb
- crewai
- python313Packages.crewai
- python313Packages.llama-index-vector-stores-chroma
- open-webui
- python314Packages.chromadb
- python314Packages.crewai
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.langchain-chroma
- seagoat
- python313Packages.langchain-chroma
- vimPlugins.vectorcode-nvim
- vectorcode

  :white_check_mark: 2 packages built:

- python313Packages.pypika
- python314Packages.pypika

---
### `aarch64-linux`

  :fast_forward: 11 packages marked as broken and skipped:

- python313Packages.chromadb
- open-webui
- crewai
- python313Packages.crewai
- python313Packages.llama-index-vector-stores-chroma
- python314Packages.crewai
- python314Packages.chromadb
- python314Packages.llama-index-vector-stores-chroma
- seagoat
- python313Packages.langchain-chroma
- python314Packages.langchain-chroma

  :white_check_mark: 2 packages built:

- python313Packages.pypika
- python314Packages.pypika

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 10 packages marked as broken and skipped:

- open-webui
- python313Packages.chromadb
- python313Packages.langchain-chroma
- python313Packages.llama-index-vector-stores-chroma
- python314Packages.chromadb
- python314Packages.langchain-chroma
- python314Packages.llama-index-vector-stores-chroma
- seagoat
- vectorcode
- vimPlugins.vectorcode-nvim

  :white_check_mark: 2 packages built:

- python313Packages.pypika
- python314Packages.pypika
