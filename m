From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.146 -> 6.5.0
Date: Sat, 01 Aug 2026 14:39:29 +0000
Message-ID: <548002.c5151893299@nixpkgs.nixlore.dev>
In-Reply-To: <548002@nixpkgs.nixlore.dev>
References: <548002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548002#issuecomment-5151893299
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548002`
Commit: [`3a0a89a4419c590e7b5c33e98196c34f2e4e22d3`](https://github.com/NixOS/nixpkgs/commit/3a0a89a4419c590e7b5c33e98196c34f2e4e22d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a0a89a4419c590e7b5c33e98196c34f2e4e22d3..pull/548002/head))
Merge: [`642bb55646d227b0ea980ffd138376ce5570717f`](https://github.com/NixOS/nixpkgs/commit/642bb55646d227b0ea980ffd138376ce5570717f)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/30704049358/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/65kimjii4r0azdz05d8gyl8z4s3vf7x4-metasploit-framework-6.5.0 \
  /nix/store/fb5xzdkpd5j9f3iwrp9q3acs2smn3kvz-armitage-1.0-unstable-2022-12-05 \
  /nix/store/ir20l2874iyj89v0mk5x60vg9sgmkfzd-msfpc-1.4.5 \
  /nix/store/m28h41iy2npshis2h0flnbrsiw1ypv7f-social-engineer-toolkit-8.0.3
```
---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit
