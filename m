From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir: 3.2.3 -> 3.2.4
Date: Sat, 07 Nov 2026 07:44:27 +0000
Message-ID: <584211.c6704065199@nixpkgs.nixlore.dev>
In-Reply-To: <584211@nixpkgs.nixlore.dev>
References: <584211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584211#issuecomment-6704065199
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584211`
Commit: [`bbcd102062f0b5b5d8f984349c75bac0643e86e0`](https://github.com/NixOS/nixpkgs/commit/bbcd102062f0b5b5d8f984349c75bac0643e86e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbcd102062f0b5b5d8f984349c75bac0643e86e0..pull/584211/head))
Merge: [`0f49d99c5e2961c749a7258f595f597107b65db9`](https://github.com/NixOS/nixpkgs/commit/0f49d99c5e2961c749a7258f595f597107b65db9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42351778148/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5kq5scnc9im27j4i9pdg2wflyq3rxv1m-mimir-3.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mafjmb2ahmi2x564fx3nlnhgd71gajfk-mimir-3.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3l9vzcd6ggb5j3liqq2mm0zq518nga2f-mimir-3.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mimir

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mimir

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mimir
