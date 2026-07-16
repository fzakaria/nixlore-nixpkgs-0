From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vnstat: add RFC-42 settings and NixOS test
Date: Thu, 16 Jul 2026 10:19:07 +0000
Message-ID: <514050.c4990731831@nixpkgs.nixlore.dev>
In-Reply-To: <514050@nixpkgs.nixlore.dev>
References: <514050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514050#issuecomment-4990731831
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 514050 --package nixosTests.vnstat`
Commit: [`8f5b9b403d517efec46f09003fdf6b743ca67263`](https://github.com/NixOS/nixpkgs/commit/8f5b9b403d517efec46f09003fdf6b743ca67263) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f5b9b403d517efec46f09003fdf6b743ca67263..pull/514050/head))
Merge: [`ec5af4e9d127f813d74c1ee91bac637ac5c196aa`](https://github.com/NixOS/nixpkgs/commit/ec5af4e9d127f813d74c1ee91bac637ac5c196aa)

Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/29490227040/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/5vhbymmhab8snzrycxk2xrjzz94wyp03-vm-test-run-vnstat
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.vnstat

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.vnstat
