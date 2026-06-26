From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.138 -> 6.4.141
Date: Fri, 26 Jun 2026 04:56:44 +0000
Message-ID: <535464.c4806485016@nixpkgs.nixlore.dev>
In-Reply-To: <535464@nixpkgs.nixlore.dev>
References: <535464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535464#issuecomment-4806485016
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 535464`
Commit: [`5ed9fbed94b95306c60ffe4e750aa6bca3402980`](https://github.com/NixOS/nixpkgs/commit/5ed9fbed94b95306c60ffe4e750aa6bca3402980) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ed9fbed94b95306c60ffe4e750aa6bca3402980..pull/535464/head))
Merge: [`317a1b730ab479e73261a2218a9960a416756008`](https://github.com/NixOS/nixpkgs/commit/317a1b730ab479e73261a2218a9960a416756008)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/28215695059/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/i7dhr1ia5dl1km35470g85p061vxwlxp-msfpc-1.4.5 \
  /nix/store/q17h3q5mci7ngzn3dw2qgpmgww1bzl25-metasploit-framework-6.4.141 \
  /nix/store/lffvcbp4frbh1cqa5yp9dnx11zbczqq9-armitage-unstable-2022-12-05 \
  /nix/store/bb9pi6bsgqczch5zj6p1845ix1r8arzk-social-engineer-toolkit-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/r81c2jh5awf4iiy56m6ngy3ajk4pd3la-social-engineer-toolkit-8.0.3 \
  /nix/store/5cx5i2d8kz573gsgln4xpn6dl2pcgh04-metasploit-framework-6.4.141 \
  /nix/store/1whbi4lqf56w2xkpivfayhl3z7rs5hgj-armitage-unstable-2022-12-05 \
  /nix/store/01mznc272lgfqx8a83pp0mm881m4ar0w-msfpc-1.4.5
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/s76vazziw1865xxpd349dlgyhvdz9s9s-metasploit-framework-6.4.141 \
  /nix/store/yqap64a8i0xz2f6bgaf0iw9qisz99v63-social-engineer-toolkit-8.0.3 \
  /nix/store/hf1i99c2ahgw9g0nwaprhqs7nxphfkz9-msfpc-1.4.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/mvkg0m6g3bb6l571zqfd78ax8ky71bp0-metasploit-framework-6.4.141 \
  /nix/store/1ni1lvckjnixgz9f2kzwn8cg4d0ms3sx-msfpc-1.4.5 \
  /nix/store/0gw0m17v3jn10z0jk4z351k7r46ks99p-social-engineer-toolkit-8.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- armitage

  :white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- armitage

  :white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit
