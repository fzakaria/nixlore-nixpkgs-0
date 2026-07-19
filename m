From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.141 -> 6.4.144
Date: Sun, 19 Jul 2026 05:20:31 +0000
Message-ID: <543417.c5014534519@nixpkgs.nixlore.dev>
In-Reply-To: <543417@nixpkgs.nixlore.dev>
References: <543417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543417#issuecomment-5014534519
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543417`
Commit: [`b13c324edbc1babd03fcd01f00e169019bfa3413`](https://github.com/NixOS/nixpkgs/commit/b13c324edbc1babd03fcd01f00e169019bfa3413) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b13c324edbc1babd03fcd01f00e169019bfa3413..pull/543417/head))
Merge: [`8bd11222aa0fcfc5b971f449d9c23e4d081f2639`](https://github.com/NixOS/nixpkgs/commit/8bd11222aa0fcfc5b971f449d9c23e4d081f2639)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29674353406/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/45ws8ylih04qrdshxad7x1p0qdh7ry56-metasploit-framework-6.4.144 \
  /nix/store/xkr45jwwpkv4fz9yxvcvy3zjbwyb1y56-social-engineer-toolkit-8.0.3 \
  /nix/store/myhpnfcx56fpmh8scmpm13v73gmfcj0g-armitage-1.0-unstable-2022-12-05 \
  /nix/store/10pifgnyz7f8wj0r72a7v44c6b2vvnyw-msfpc-1.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/k5c7qd9ncnd844n24a1sphbkgjrf2y37-armitage-1.0-unstable-2022-12-05 \
  /nix/store/jcga1cs1xsxq04h8l9q303mx7i04n49j-metasploit-framework-6.4.144 \
  /nix/store/kdm2gjcqml2h4f6b848gn7q1m4dgcisn-msfpc-1.4.5 \
  /nix/store/g2fb510i8hdq3xsvifk2p0z9kvkfp0ps-social-engineer-toolkit-8.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/lc4310mzd25xmkxjfpc62wyf3h731ggm-metasploit-framework-6.4.144 \
  /nix/store/8y45155ajmzm4vh12yfjjs26w3rzhbxs-msfpc-1.4.5 \
  /nix/store/631kjla3vs34jcz5wc2nnn6y93jg1zsv-social-engineer-toolkit-8.0.3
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
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- armitage

  :white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit
