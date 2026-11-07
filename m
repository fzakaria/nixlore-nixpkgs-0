From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyfetch: 2.1.0 -> 2.1.1
Date: Sat, 07 Nov 2026 12:34:02 +0000
Message-ID: <584459.c6707001760@nixpkgs.nixlore.dev>
In-Reply-To: <584459@nixpkgs.nixlore.dev>
References: <584459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584459#issuecomment-6707001760
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584459`
Commit: [`1f2f15f372a7bda709249cd34444f20241fa0635`](https://github.com/NixOS/nixpkgs/commit/1f2f15f372a7bda709249cd34444f20241fa0635) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f2f15f372a7bda709249cd34444f20241fa0635..pull/584459/head))
Merge: [`781c6c755636a6127f9d99365c637594c242d8ca`](https://github.com/NixOS/nixpkgs/commit/781c6c755636a6127f9d99365c637594c242d8ca)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/42372462536/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/105mc84axzn8xms77v3nc56x7alk8pbh-hyfetch-2.1.1-man \
  /nix/store/cd37s6csipnipbkpa50aj9pwahrz07zr-hyfetch-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/aa5c9fyrakq704np9df8knl09rqs4cjj-hyfetch-2.1.1 \
  /nix/store/rnn1h10iy1pbffzzksch6szg2qan57kc-hyfetch-2.1.1-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/7djyzaappamfrdw9j2xxqx90wfsvrmfi-hyfetch-2.1.1-man \
  /nix/store/7772i9bwynd3gniazmji4767lkg3fp5b-hyfetch-2.1.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- hyfetch

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- hyfetch

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- hyfetch
