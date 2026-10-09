From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.5.3 -> 6.5.6
Date: Fri, 09 Oct 2026 05:43:18 +0000
Message-ID: <571998.c6075079448@nixpkgs.nixlore.dev>
In-Reply-To: <571998@nixpkgs.nixlore.dev>
References: <571998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571998#issuecomment-6075079448
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 571998`
Commit: [`d41489f2dd6538c1d41f07b7e4afb96de0e87b61`](https://github.com/NixOS/nixpkgs/commit/d41489f2dd6538c1d41f07b7e4afb96de0e87b61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d41489f2dd6538c1d41f07b7e4afb96de0e87b61..pull/571998/head))
Merge: [`cdbb6cf7aad18bb591b9d829e6aa1de4efda76f5`](https://github.com/NixOS/nixpkgs/commit/cdbb6cf7aad18bb591b9d829e6aa1de4efda76f5)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/37888617730/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/c51sjbx5qb8g5gnhkcysm1g7h4y8f11g-armitage-1.0-unstable-2022-12-05 \
  /nix/store/g04y1mb6dk55mmj41h48ysvkyc9n4bdp-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/dqgg5wj6j668izmgbkqfphff9r5jl38z-social-engineer-toolkit-8.0.3 \
  /nix/store/xqlgiiv4k4c83y9rc8f939p0xj3m8xac-metasploit-framework-6.5.6 \
  /nix/store/412r4kcy4yybpxxmsvwm3y3x4f0yywap-msfpc-1.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/jdbzbzachr47y3i98q5hmzzaw4m5lli1-msfpc-1.4.5 \
  /nix/store/69dfsmcyd7mnq2s3mcv4rm5wp0f971jf-metasploit-framework-6.5.6 \
  /nix/store/qzclnr7lgxhsw6vv443s2c5jd0pyvpwg-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/7schrd2v9vpxp1z23q6bx3xmckmz5fyl-armitage-1.0-unstable-2022-12-05 \
  /nix/store/d0sbqg0i1n3wzbhrcrnnk6hwl8kccxaz-social-engineer-toolkit-8.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ynyvhgcbj12qx745pyh052zj9lm3izb8-metasploit-framework-6.5.6 \
  /nix/store/xfcndlw3alzhg2ambrnd8qpg3d2pcp9f-msfpc-1.4.5 \
  /nix/store/kqyk9wf0yd6s0jlq9hrfihv4gqrcs5rp-social-engineer-toolkit-8.0.3 \
  /nix/store/0f3s1ad3bnhygavgsj5am6ml8gsnn8v4-nmapautomator-0-unstable-2021-04-10
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- metasploit
- armitage
- msfpc
- nmapautomator
- social-engineer-toolkit

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- metasploit
- msfpc
- nmapautomator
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
