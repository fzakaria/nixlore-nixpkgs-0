From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gophertube: 2.8.0 -> 2.8.2
Date: Fri, 23 Oct 2026 06:37:27 +0000
Message-ID: <556024.c6359057911@nixpkgs.nixlore.dev>
In-Reply-To: <556024@nixpkgs.nixlore.dev>
References: <556024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556024#issuecomment-6359057911
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556024`
Commit: [`302fd2a5311911a6233c6c9dc7c2c851ece5b39a`](https://github.com/NixOS/nixpkgs/commit/302fd2a5311911a6233c6c9dc7c2c851ece5b39a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/302fd2a5311911a6233c6c9dc7c2c851ece5b39a..pull/556024/head))
Merge: [`aba4b67da72f0cc7311f71d8e4d404b4e14c3560`](https://github.com/NixOS/nixpkgs/commit/aba4b67da72f0cc7311f71d8e4d404b4e14c3560)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39912141170/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/djpl3aa5lg2wn4qdv0y8cqsw61akc43a-gophertube-2.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bad155x97q7kznjiwi9dz2zfiam05vw3-gophertube-2.8.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vbzmaa7fq72sdzhhwna8qcwr1q8qparn-gophertube-2.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gophertube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gophertube

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gophertube
