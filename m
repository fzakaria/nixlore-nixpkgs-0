From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-embeddings-openai: 0.6.0 -> 0.8.0
Date: Tue, 24 Nov 2026 07:58:26 +0000
Message-ID: <560017.c7125578486@nixpkgs.nixlore.dev>
In-Reply-To: <560017@nixpkgs.nixlore.dev>
References: <560017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560017#issuecomment-7125578486
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 560017`
Commit: [`3b01958f3e944805a8528082a7b498d05ad23e5d`](https://github.com/NixOS/nixpkgs/commit/3b01958f3e944805a8528082a7b498d05ad23e5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b01958f3e944805a8528082a7b498d05ad23e5d..pull/560017/head))
Merge: [`a6471c7e544792567c0a190c64b8820954016d44`](https://github.com/NixOS/nixpkgs/commit/a6471c7e544792567c0a190c64b8820954016d44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45350289132/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lvrczabi1yj6ha1b6ynyiwx3s6vaq07v-python3.13-llama-index-embeddings-openai-0.8.0 \
  /nix/store/lkqg0ih0k2ya0na8ahyal5s5x133pc98-python3.13-llama-index-embeddings-openai-0.8.0-dist \
  /nix/store/296lafjhikr42h1zsqd673zh4hh4jc93-python3.14-llama-index-embeddings-openai-0.8.0-dist \
  /nix/store/vgnk3g3yb76b6prds3rbcn9wfbz0rfyw-python3.14-llama-index-embeddings-openai-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9sb223rwv9bf3svvy9ffn69xdzd8y20-python3.13-llama-index-embeddings-openai-0.8.0-dist \
  /nix/store/62zc4phh4xpqj8s52c2viakknrv45jk1-python3.14-llama-index-embeddings-openai-0.8.0 \
  /nix/store/2gijj7lkj669vbq605qrlr7hpqhp1fwr-python3.13-llama-index-embeddings-openai-0.8.0 \
  /nix/store/nw89rc3sy64izagvq75akxz8wqvdkd78-python3.14-llama-index-embeddings-openai-0.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/708xp12zfyvzifsv6vy11prw7nl4yiy7-python3.14-llama-index-embeddings-openai-0.8.0-dist \
  /nix/store/bvva9kcv34af00i308ipfby9cyzhi56l-python3.14-llama-index-embeddings-openai-0.8.0 \
  /nix/store/yrkxmi2b4zs8hcnlhhd7k7bs42hq35m0-python3.13-llama-index-embeddings-openai-0.8.0-dist \
  /nix/store/xf077b46d7nwfm893wy6rsvm4pplqjbx-python3.13-llama-index-embeddings-openai-0.8.0
```
---
### `x86_64-linux`

  :x: 9 packages failed to build:

- python313Packages.llama-index-cli
- python313Packages.llama-index
- python313Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-s3
- paperless-ngx

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- python313Packages.llama-index-cli
- python313Packages.llama-index
- python313Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-s3
- paperless-ngx

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- paperless-ngx
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-readers-s3
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-readers-s3

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai
