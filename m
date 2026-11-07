From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.143.17183 -> 1.143.17232
Date: Sat, 07 Nov 2026 08:06:16 +0000
Message-ID: <584292.c6704277768@nixpkgs.nixlore.dev>
In-Reply-To: <584292@nixpkgs.nixlore.dev>
References: <584292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584292#issuecomment-6704277768
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584292`
Commit: [`d414fbdb17a6b128e28054bb6c5715aacf8fade5`](https://github.com/NixOS/nixpkgs/commit/d414fbdb17a6b128e28054bb6c5715aacf8fade5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d414fbdb17a6b128e28054bb6c5715aacf8fade5..pull/584292/head))
Merge: [`87feff89afa3c4b5f36901fac70d481f959e8cf0`](https://github.com/NixOS/nixpkgs/commit/87feff89afa3c4b5f36901fac70d481f959e8cf0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348317515/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/59sxsqm54h1dbbd0zhihq2lqqc4rdxj0-vscodium-1.143.17232 \
  /nix/store/w28gjb5bjmka1rmvp576m0qmd6i03lj8-vscode-langservers-extracted-1.143.17232 \
  /nix/store/91xgwdjwjc2zs6xcjaidydgvjvrcac16-codium-1.143.17232
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l1h4q1qlyifpdp0v37sd2rrmggr6a6z5-vscodium-1.143.17232 \
  /nix/store/1jvyf0xj0wl8n37gxni7jlahmia1bf92-codium-1.143.17232 \
  /nix/store/jkyq20jkfp18s205aqxh6phwqy3zkqpm-vscode-langservers-extracted-1.143.17232
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8w1bnmwzr1n0rzy8x3s32ihw4cd0znn8-vscode-langservers-extracted-1.143.17232 \
  /nix/store/l5simm1bnvqi3k1yiq6bhdcsqsqq7wj6-vscodium-1.143.17232
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- vscode-langservers-extracted
- vscodium
- vscodium-fhs

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- vscode-langservers-extracted
- vscodium
- vscodium-fhs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- vscode-langservers-extracted
- vscodium
