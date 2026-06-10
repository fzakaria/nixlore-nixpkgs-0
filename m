From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] ifstate: 2.3.0 -> 2.4.1
Date: Wed, 10 Jun 2026 16:27:36 +0000
Message-ID: <530418.c4672208420@nixpkgs.nixlore.dev>
In-Reply-To: <530418@nixpkgs.nixlore.dev>
References: <530418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530418#issuecomment-4672208420
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`feda3ef`](https://github.com/Defelo/nixpkgs-review-gha/commit/feda3ef36fd99c4a0055d697fb32bb0565b852cd))

Command: `nixpkgs-review pr 530418 -a ifstate.tests`
Commit: [`f3ca6e110189db5bb10af0bc0395191c146e02e9`](https://github.com/NixOS/nixpkgs/commit/f3ca6e110189db5bb10af0bc0395191c146e02e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3ca6e110189db5bb10af0bc0395191c146e02e9..pull/530418/head))
Merge: [`02b32f6fed1fe329303158c3513417087d6d46ef`](https://github.com/NixOS/nixpkgs/commit/02b32f6fed1fe329303158c3513417087d6d46ef)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27289614703/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/164pjq72876bnd44var2lk2h5xj6bhky-ifstate-2.4.1-dist \
  /nix/store/d5la663pqfhj8gndkrh8ia3fmbzi7gyr-vm-test-run-ifstate-ping \
  /nix/store/3b71b74l1cjgvazai4dka4sk0xnnjkdk-vm-test-run-ifstate-initrd \
  /nix/store/4v4xis9lf7jh049cp4nm7cn2d8p9wap2-ifstate-2.4.1 \
  /nix/store/fxmb91nxsvc8nzkf850zxav5wzy513j8-vm-test-run-ifstate-initrd-partial-broken-config \
  /nix/store/m3np9lm6g2bzd9qydxxbjqpw2avrrcxv-vm-test-run-ifstate-wireguard \
  /nix/store/07jw9lsany0bsdqlwrfk3xr7b9g2s40y-vm-test-run-ifstate-partial-broken-config \
  /nix/store/xgx0bykrmqaiy62wncqwb9n6dfqh0s8c-vm-test-run-ifstate-initrd-wireguard
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/87fdx5biwhjhasvyf92xl6ykma9qswp6-ifstate-2.4.1-dist \
  /nix/store/fvrh66n5x272ka17gx2fadq4i7dkxyxj-ifstate-2.4.1
```
---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- ifstate
- ifstate.tests.initrd
- ifstate.tests.initrd-partial-broken-config
- ifstate.tests.initrd-wireguard
- ifstate.tests.partial-broken-config
- ifstate.tests.ping
- ifstate.tests.wireguard

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ifstate
:grey_question: 6 packages not supported on this runner:

- ifstate.tests.initrd
- ifstate.tests.initrd-partial-broken-config
- ifstate.tests.initrd-wireguard
- ifstate.tests.partial-broken-config
- ifstate.tests.ping
- ifstate.tests.wireguard

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
