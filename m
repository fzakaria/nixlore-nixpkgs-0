From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.5.8 -> 6.5.9
Date: Sat, 07 Nov 2026 12:50:23 +0000
Message-ID: <584458.c6707163463@nixpkgs.nixlore.dev>
In-Reply-To: <584458@nixpkgs.nixlore.dev>
References: <584458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584458#issuecomment-6707163463
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584458`
Commit: [`8785e721b52848a900d37913995c65c4ceb4e10f`](https://github.com/NixOS/nixpkgs/commit/8785e721b52848a900d37913995c65c4ceb4e10f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8785e721b52848a900d37913995c65c4ceb4e10f..pull/584458/head))
Merge: [`e73743ca3a4132b76be67194dbfd9ea463937679`](https://github.com/NixOS/nixpkgs/commit/e73743ca3a4132b76be67194dbfd9ea463937679)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/42372857491/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/4p799pf55hpw8isc6xcp6s58dlk8jpb2-msfpc-1.4.5 \
  /nix/store/mxz7mbwbsfg0hyglrwvyxy4iw7a39jmq-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/f35394dhnpdzkwga3ndfq3plp6y2mgk5-metasploit-framework-6.5.9 \
  /nix/store/x0hdvs1li2byzdn83wn18si3q6hwh1yw-armitage-1.0-unstable-2022-12-05 \
  /nix/store/zp5fa71iq5k2xl8f3yqqj39phk4kbjy2-social-engineer-toolkit-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/axc6srmhb7vrj4v5z19shxgjiivz1yym-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/8fcflxb7pm0hh16806bswcnmibnq53dj-armitage-1.0-unstable-2022-12-05 \
  /nix/store/i8jzr53vhsm20y24hrnig1lgffn421mv-msfpc-1.4.5 \
  /nix/store/3gb0vqfk9q4g752xy8cq32ssr16ifnfy-metasploit-framework-6.5.9 \
  /nix/store/x1pp5zlgd9d2f525a10s567c2fjfac1n-social-engineer-toolkit-8.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/qq5ynacs6baj2ai2vhng4513wvm8vnsq-metasploit-framework-6.5.9 \
  /nix/store/8gwdgy0zhnbz0adily9m48gag2z2z95l-msfpc-1.4.5 \
  /nix/store/zj0vpnxswhp2y64avqkki6wvn3vfxp0k-social-engineer-toolkit-8.0.3 \
  /nix/store/fq2d057099jb3pj1zvbyhvjq6izj6wd9-nmapautomator-0-unstable-2021-04-10
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- metasploit
- nmapautomator
- msfpc
- armitage
- social-engineer-toolkit

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- metasploit
- nmapautomator
- msfpc
- armitage
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- armitage
:white_check_mark: 4 packages built:

- metasploit
- msfpc
- nmapautomator
- social-engineer-toolkit
