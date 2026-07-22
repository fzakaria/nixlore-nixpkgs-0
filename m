From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] jadx: 1.5.5 -> 1.5.6
Date: Wed, 22 Jul 2026 22:01:13 +0000
Message-ID: <544672.c5052072163@nixpkgs.nixlore.dev>
In-Reply-To: <544672@nixpkgs.nixlore.dev>
References: <544672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544672#issuecomment-5052072163
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 544672`
Commit: [`4a11796a0b0f545c56f0dcfe59788ed1ed8bc93d`](https://github.com/NixOS/nixpkgs/commit/4a11796a0b0f545c56f0dcfe59788ed1ed8bc93d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a11796a0b0f545c56f0dcfe59788ed1ed8bc93d..pull/544672/head))
Merge: [`e0baedfd83bbb534199bf1dfc10ee58b0a0c7279`](https://github.com/NixOS/nixpkgs/commit/e0baedfd83bbb534199bf1dfc10ee58b0a0c7279)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29960787453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/2qxpy7jkf5i1p80wzji25l1fd43rx8i4-apkleaks-2.6.3 \
  /nix/store/anrg31ybcccsshqnw583k6x53li3ylci-apkleaks-2.6.3-dist \
  /nix/store/fpl84vabar1g73wvcw46g3gbm77gp96s-jadx-1.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/gizm76zww7f4prk6m02faxp606fyxj0k-apkleaks-2.6.3-dist \
  /nix/store/ksy4gi959jrr4amixgrnzwnlrx5ms6p1-apkleaks-2.6.3 \
  /nix/store/qmb9yz0siag3s4y121ysfaqaq670fzlv-jadx-1.5.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/008y6mvj659wh6ilmq4kmv8x051pal94-jadx-1.5.6 \
  /nix/store/fbbcdg616hv7wix2wfh8xn8r9w1c2p8f-apkleaks-2.6.3-dist \
  /nix/store/436ivxvzzjqjswj36f9l148pflyxl81n-apkleaks-2.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- apkleaks
- jadx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- apkleaks
- jadx

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- apkleaks
- jadx
