From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] radicle-httpd: 0.20.0 -> 0.22.0, modernize, adopt
Date: Sun, 04 Jan 2026 13:51:22 +0000
Message-ID: <476850.c3708105031@nixpkgs.nixlore.dev>
In-Reply-To: <476850@nixpkgs.nixlore.dev>
References: <476850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476850#issuecomment-3708105031
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476850 -a nixosTests.radicle`
Commit: [`4178a90eec325011b54d18b8d75966edca69db6d`](https://github.com/NixOS/nixpkgs/commit/4178a90eec325011b54d18b8d75966edca69db6d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4178a90eec325011b54d18b8d75966edca69db6d..pull/476850/head))
Merge: [`f3ee8bc3bff91a682ede8fe9d7265e1ba81526b3`](https://github.com/NixOS/nixpkgs/commit/f3ee8bc3bff91a682ede8fe9d7265e1ba81526b3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20693620406

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476850-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8bv1av1jjkf1v52gs8clxzg3yz788yzv-radicle-explorer-0.21.0 \
  /nix/store/wgsxa7kqggkbc20v1lrj3jv2bh8rqzww-radicle-httpd-0.21.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.radicle

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
