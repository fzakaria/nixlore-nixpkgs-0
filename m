From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: 1.25.0 -> 1.46.0
Date: Sun, 25 Oct 2026 08:47:44 +0000
Message-ID: <554916.c6395575504@nixpkgs.nixlore.dev>
In-Reply-To: <554916@nixpkgs.nixlore.dev>
References: <554916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554916#issuecomment-6395575504
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554916`
Commit: [`756e4e54a65371d17ec7a906c5c7b83f0f8379da`](https://github.com/NixOS/nixpkgs/commit/756e4e54a65371d17ec7a906c5c7b83f0f8379da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/756e4e54a65371d17ec7a906c5c7b83f0f8379da..pull/554916/head))
Merge: [`783da7d809288dd04f0a3d2e0b610878f70bb4ac`](https://github.com/NixOS/nixpkgs/commit/783da7d809288dd04f0a3d2e0b610878f70bb4ac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40177495523/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xzwdpil7bqc2s2kndzqc5f2ijm561dz-yandex-cloud-1.41.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0gbg38hyy933ifds96lyk81khxv74ch8-yandex-cloud-1.41.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wm49m9mcn2r20g71sf44bqb28d1zzvln-yandex-cloud-1.41.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yandex-cloud

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yandex-cloud

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yandex-cloud
