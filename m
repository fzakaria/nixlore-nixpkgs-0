From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pffft: 1.1.0 -> 1.3.0
Date: Wed, 11 Nov 2026 10:47:51 +0000
Message-ID: <586555.c6793779889@nixpkgs.nixlore.dev>
In-Reply-To: <586555@nixpkgs.nixlore.dev>
References: <586555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586555#issuecomment-6793779889
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586555`
Commit: [`66b9cba1d836f0794d48130171d1aab7fc8c3bd9`](https://github.com/NixOS/nixpkgs/commit/66b9cba1d836f0794d48130171d1aab7fc8c3bd9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66b9cba1d836f0794d48130171d1aab7fc8c3bd9..pull/586555/head))
Merge: [`25c28cbd62913fdb7e881eaff62b86fd6f37473d`](https://github.com/NixOS/nixpkgs/commit/25c28cbd62913fdb7e881eaff62b86fd6f37473d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43005686546/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h3d8lq74rm4lszynqwzmv0ph6mm947n8-pffft-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q2vbrp8yqfz8faxqj8bpjzbn9g37ikxz-pffft-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kga8y1kydqknjh2dgvprrwiwi919zq2m-pffft-1.3.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- hobbits

  :white_check_mark: 1 package built:

- pffft

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hobbits

  :white_check_mark: 1 package built:

- pffft

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hobbits

  :white_check_mark: 1 package built:

- pffft
