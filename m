From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnats-c: 3.13.0 -> 3.15.0
Date: Thu, 22 Oct 2026 15:10:10 +0000
Message-ID: <564319.c6344135533@nixpkgs.nixlore.dev>
In-Reply-To: <564319@nixpkgs.nixlore.dev>
References: <564319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564319#issuecomment-6344135533
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564319`
Commit: [`bb40656c3a6f6203b29c99a085e3e5865f13cb56`](https://github.com/NixOS/nixpkgs/commit/bb40656c3a6f6203b29c99a085e3e5865f13cb56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb40656c3a6f6203b29c99a085e3e5865f13cb56..pull/564319/head))
Merge: [`3e40c99e11de70cd5c2ad6591ee5f634017c7e65`](https://github.com/NixOS/nixpkgs/commit/3e40c99e11de70cd5c2ad6591ee5f634017c7e65)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39800779420/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vw54qbjqvcvc12dqh6asmslb21nym0vf-libnats-3.14.0 \
  /nix/store/g56qaiz86y2m8as4lgnk7ylniscywj51-libnats-3.14.0-dev \
  /nix/store/0ihcf166zk1gv6ny64n7hm1wznrkgsk4-libnats-3.14.0-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/08ah3skcfzj7xy0pdlvz9ghqgcldpgs7-libnats-3.14.0 \
  /nix/store/s1wd4dy85543hpn68pn92gwv3sdpdbvg-libnats-3.14.0-dev \
  /nix/store/67vivfmzlfshf648v0hs7rd4zfv1sl1v-libnats-3.14.0-debug
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y57209capjzr9wqzv4gc38ga6r8ymkxw-libnats-3.14.0 \
  /nix/store/8cfgqhgnaa3nmkjrpmxghy5g2ff19jsd-libnats-3.14.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libnats-c

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libnats-c

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libnats-c
