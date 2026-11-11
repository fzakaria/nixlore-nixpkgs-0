From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-meta: 1.19.33 -> 1.19.34
Date: Wed, 11 Nov 2026 10:40:10 +0000
Message-ID: <586599.c6793625877@nixpkgs.nixlore.dev>
In-Reply-To: <586599@nixpkgs.nixlore.dev>
References: <586599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586599#issuecomment-6793625877
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586599`
Commit: [`b5c93a02d767db70247bbe01c18d6c01074fd6eb`](https://github.com/NixOS/nixpkgs/commit/b5c93a02d767db70247bbe01c18d6c01074fd6eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5c93a02d767db70247bbe01c18d6c01074fd6eb..pull/586599/head))
Merge: [`b0e6d0b4db6e9562c1d9d43096bf2c29b14f3fa3`](https://github.com/NixOS/nixpkgs/commit/b0e6d0b4db6e9562c1d9d43096bf2c29b14f3fa3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43003262340/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3pla6jzqyi93h93m4xq9w7q604cj95m7-stelliberty-2.0.36 \
  /nix/store/dgwpcy2hvzssl1kz7kgbk31gk920l3gx-clash-verge-rev-2.5.2 \
  /nix/store/ypkpmdy9gg3zssixl012y9ikal40lb7j-clash-meta-1.19.34 \
  /nix/store/2470isqq9kyb0rpbkia9bnzymvvf3m8g-mihomo-1.19.34 \
  /nix/store/mjc1q03dxbpzhhgciri0b6vawyykjwai-sparkle-1.26.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qmjgzdyb2n1s7whnz77mbgc815a6sd9-mihomo-1.19.34 \
  /nix/store/31zwivv4glsyl911g21viyf67ri3amy9-clash-verge-rev-2.5.2 \
  /nix/store/n74ziv7lzkrb7axcgkv8zbss2adxs5wl-stelliberty-2.0.36 \
  /nix/store/3f476lbbiwcwgfrsl4h7s68jjncpd27l-clash-meta-1.19.34 \
  /nix/store/pijn2mcbprgaslbalb40d2ssajma6xr4-sparkle-1.26.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wcjhiz4kmn8nzrqdqb2h2pk29qm0bk1p-mihomo-1.19.34 \
  /nix/store/91hdv6dpld4vi6kscli7qjaggb7mhl14-clash-meta-1.19.34 \
  /nix/store/bjcy83lzw33iw2khv1yhdw8gqc62spwn-sparkle-1.26.10
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- mihomo
- clash-meta
- stelliberty
- clash-verge-rev
- sparkle

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- mihomo
- clash-meta
- stelliberty
- clash-verge-rev
- sparkle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- clash-meta
- mihomo
- sparkle
