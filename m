From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.144 -> 6.4.146
Date: Wed, 29 Jul 2026 23:45:14 +0000
Message-ID: <547226.c5124544727@nixpkgs.nixlore.dev>
In-Reply-To: <547226@nixpkgs.nixlore.dev>
References: <547226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547226#issuecomment-5124544727
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547226`
Commit: [`a55e2185dd8ee0cd628034af14e45e37a4ef8148`](https://github.com/NixOS/nixpkgs/commit/a55e2185dd8ee0cd628034af14e45e37a4ef8148) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a55e2185dd8ee0cd628034af14e45e37a4ef8148..pull/547226/head))
Merge: [`c8c85ee5730e12fc1040cf17694d004d548f0f62`](https://github.com/NixOS/nixpkgs/commit/c8c85ee5730e12fc1040cf17694d004d548f0f62)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/30500316327/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/z044sdlisqy854h22l30xz7qipkpk300-metasploit-framework-6.4.146 \
  /nix/store/bas40lmr949gcanwsn7q4n410r3qrvha-armitage-1.0-unstable-2022-12-05 \
  /nix/store/xxg25sczy7jh6h7bqm3iqc5s8cc0sc8c-msfpc-1.4.5 \
  /nix/store/950x8chcrfwhq3z29a4xbkbcsjz27vgs-social-engineer-toolkit-8.0.3
```
---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit
