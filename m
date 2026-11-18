From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ecoflow-exporter: 1.6.0 -> 2.0.0
Date: Wed, 18 Nov 2026 20:22:54 +0000
Message-ID: <589764.c6990543193@nixpkgs.nixlore.dev>
In-Reply-To: <589764@nixpkgs.nixlore.dev>
References: <589764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589764#issuecomment-6990543193
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589764`
Commit: [`38c637bbe74656a165729c7553dcc3ac7f3ad024`](https://github.com/NixOS/nixpkgs/commit/38c637bbe74656a165729c7553dcc3ac7f3ad024) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38c637bbe74656a165729c7553dcc3ac7f3ad024..pull/589764/head))
Merge: [`bdb489e0b445619f7344a6639668387191919cb7`](https://github.com/NixOS/nixpkgs/commit/bdb489e0b445619f7344a6639668387191919cb7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44389038740/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xrwb19cm0qdbf1h9s7bh87jcjdzrgk19-go-ecoflow-exporter-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qsck3gapcqh59cczsk1xz45c00yr6nw2-go-ecoflow-exporter-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-ecoflow-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-ecoflow-exporter

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- go-ecoflow-exporter
