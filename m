From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.perplexityai: 0.46.1 -> 0.50.0
Date: Sun, 29 Nov 2026 00:16:23 +0000
Message-ID: <594732.c7247996943@nixpkgs.nixlore.dev>
In-Reply-To: <594732@nixpkgs.nixlore.dev>
References: <594732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594732#issuecomment-7247996943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594732`
Commit: [`fe93f7cda16b48afe909df26ebbc6dba92eff5fb`](https://github.com/NixOS/nixpkgs/commit/fe93f7cda16b48afe909df26ebbc6dba92eff5fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe93f7cda16b48afe909df26ebbc6dba92eff5fb..pull/594732/head))
Merge: [`cbd902f5b032f2370f5594bb1885ca1c1303f3e1`](https://github.com/NixOS/nixpkgs/commit/cbd902f5b032f2370f5594bb1885ca1c1303f3e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204471079/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jlsl92gbm7m8kpy56ah448maxbwk6ixy-python3.13-perplexityai-0.50.0 \
  /nix/store/ni40fk9py0778d6hwl0blnfsgnd2l3wq-python3.13-langchain-perplexity-1.5.0 \
  /nix/store/zgmcswmc3755cmdn750xm0x9c811hh0x-python3.14-langchain-perplexity-1.5.0-dist \
  /nix/store/icr7xxd3b95dpvh2fwwx39bk5x2rjqny-python3.14-langchain-perplexity-1.5.0 \
  /nix/store/cvawv1fm03szp9lxmqkswv91qyx3bfbk-python3.13-langchain-perplexity-1.5.0-dist \
  /nix/store/rqabn28xhrjb8j6kzdn00c2z03hzdccm-python3.13-perplexityai-0.50.0-dist \
  /nix/store/93vb08ffrk8j38na056bidp8wzzx3zyr-python3.14-perplexityai-0.50.0-dist \
  /nix/store/iw2cgzbvij2hqkx09z738v18lsvsrkk2-python3.14-perplexityai-0.50.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8624k1ip08wlb1ab7x2q3px6zji4y9li-python3.14-perplexityai-0.50.0-dist \
  /nix/store/qwa0fpigrkg8fiw7kbqzqk2021hs9dbx-python3.14-perplexityai-0.50.0 \
  /nix/store/mw3b31b9jj5fmgs1ryqsz13dw42hr2c0-python3.13-langchain-perplexity-1.5.0 \
  /nix/store/ls41imwj5mzrdz0196r6wzmc6b7mla7v-python3.13-perplexityai-0.50.0 \
  /nix/store/wzwr98rg0lblxvppvmq995cdvij9bln3-python3.13-perplexityai-0.50.0-dist \
  /nix/store/a6vn0szji39l0hv1ll8p03kwbq3qxy6w-python3.14-langchain-perplexity-1.5.0-dist \
  /nix/store/k7dr1qjpjjqmaicnmcmakzs0c1y5x7dl-python3.13-langchain-perplexity-1.5.0-dist \
  /nix/store/gf1s7x17z2bljjxhw5xzpylpkbw7las4-python3.14-langchain-perplexity-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dflwhnjwyv8irnfaiy7vh7g57zjkpy7f-python3.13-langchain-perplexity-1.5.0 \
  /nix/store/ams7y2wgd7qpxmxv4w22q4x5xhkdb2s8-python3.13-perplexityai-0.50.0 \
  /nix/store/ahd2n2xa8a5sn0496calbkfcj3vnrkm6-python3.13-langchain-perplexity-1.5.0-dist \
  /nix/store/y11agmv7lwksbh8p4218bqcycjx4sw07-python3.13-perplexityai-0.50.0-dist \
  /nix/store/ixxsh3fl9h4v7ygavan52zsscha7izqh-python3.14-langchain-perplexity-1.5.0 \
  /nix/store/7d8hkrpq87g5qpmmgmkxwqw7nxlwhwn8-python3.14-perplexityai-0.50.0-dist \
  /nix/store/lq58h26m01gkqffqk9c5qfwa28phfcjm-python3.14-langchain-perplexity-1.5.0-dist \
  /nix/store/shimswvbfk562a3a51i1skvx5mi070kx-python3.14-perplexityai-0.50.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.perplexityai
- python314Packages.perplexityai
- python313Packages.langchain-perplexity
- python314Packages.langchain-perplexity

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.perplexityai
- python314Packages.perplexityai
- python314Packages.langchain-perplexity
- python313Packages.langchain-perplexity

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.langchain-perplexity
- python313Packages.perplexityai
- python314Packages.langchain-perplexity
- python314Packages.perplexityai
