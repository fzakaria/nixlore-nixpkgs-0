From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode: 6.4.0 -> 6.5.0
Date: Tue, 03 Nov 2026 09:12:07 +0000
Message-ID: <581560.c6599692932@nixpkgs.nixlore.dev>
In-Reply-To: <581560@nixpkgs.nixlore.dev>
References: <581560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581560#issuecomment-6599692932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581560`
Commit: [`4683a0d826f70fa5032340282c9d3e2dec6f05a0`](https://github.com/NixOS/nixpkgs/commit/4683a0d826f70fa5032340282c9d3e2dec6f05a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4683a0d826f70fa5032340282c9d3e2dec6f05a0..pull/581560/head))
Merge: [`e96c306f6c06cc7b21163dcb09fcd685d69e55ee`](https://github.com/NixOS/nixpkgs/commit/e96c306f6c06cc7b21163dcb09fcd685d69e55ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41607016139/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7xj63xqyz439ijn64z7f8drg5bnprxzq-gecode-6.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5li4ywnsw7a5gi22fpb70aivg6p4rb6-gecode-6.5.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- minizinc
- minizinc-ide

  :white_check_mark: 1 package built:

- gecode

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- minizinc
- minizinc-ide

  :white_check_mark: 1 package built:

- gecode

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- gecode
- minizinc
- minizinc-ide
