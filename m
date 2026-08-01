From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.146 -> 6.5.0
Date: Sat, 01 Aug 2026 08:31:50 +0000
Message-ID: <548002.c5150631561@nixpkgs.nixlore.dev>
In-Reply-To: <548002@nixpkgs.nixlore.dev>
References: <548002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548002#issuecomment-5150631561
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548002`
Commit: [`3a0a89a4419c590e7b5c33e98196c34f2e4e22d3`](https://github.com/NixOS/nixpkgs/commit/3a0a89a4419c590e7b5c33e98196c34f2e4e22d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a0a89a4419c590e7b5c33e98196c34f2e4e22d3..pull/548002/head))
Merge: [`642bb55646d227b0ea980ffd138376ce5570717f`](https://github.com/NixOS/nixpkgs/commit/642bb55646d227b0ea980ffd138376ce5570717f)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/30691546493/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/qbgjgmnj4mddyx0war373fqs59nkn0f2-armitage-1.0-unstable-2022-12-05 \
  /nix/store/433nb695hjb6lydwcvqzicv6a1p5nnvw-social-engineer-toolkit-8.0.3 \
  /nix/store/42qxqxw9b339mhn8fibfaskv7zc8mh8n-msfpc-1.4.5 \
  /nix/store/rp0vnc4axz01wbw2xicq8rybc5ihnqw5-metasploit-framework-6.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/wlcv8w114pq829gkril67skhv857ywcc-social-engineer-toolkit-8.0.3 \
  /nix/store/dvn0sspj6m6nc9kkmbcq18ysxas74sgr-armitage-1.0-unstable-2022-12-05 \
  /nix/store/7im0grh5zzfcd7vzh57vys0jhhgav65c-msfpc-1.4.5 \
  /nix/store/b9vcdq43kjprywxlcylyb3pyvb9h414q-metasploit-framework-6.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/65kimjii4r0azdz05d8gyl8z4s3vf7x4-metasploit-framework-6.5.0 \
  /nix/store/ir20l2874iyj89v0mk5x60vg9sgmkfzd-msfpc-1.4.5 \
  /nix/store/m28h41iy2npshis2h0flnbrsiw1ypv7f-social-engineer-toolkit-8.0.3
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
