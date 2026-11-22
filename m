From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 157.0.4341.60 -> 158.0.4370.33
Date: Sun, 22 Nov 2026 08:27:25 +0000
Message-ID: <591615.c7076529230@nixpkgs.nixlore.dev>
In-Reply-To: <591615@nixpkgs.nixlore.dev>
References: <591615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591615#issuecomment-7076529230
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591615`
Commit: [`b93f7b142ff4fac43342bfc7fea6574116ffd227`](https://github.com/NixOS/nixpkgs/commit/b93f7b142ff4fac43342bfc7fea6574116ffd227) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b93f7b142ff4fac43342bfc7fea6574116ffd227..pull/591615/head))
Merge: [`ef6ce2e34c45dc45059973dfd61a007542d38b2d`](https://github.com/NixOS/nixpkgs/commit/ef6ce2e34c45dc45059973dfd61a007542d38b2d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000296010/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2rdchg7a727s4wxziv5ry46kal7j5fng-msedgedriver-158.0.4370.33 \
  /nix/store/cib3clh3m010hzn5d3clk7krs7gbl4py-microsoft-edge-158.0.4370.33
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x8yiham578ffsbpjkx2sq8jgdw0gkqcc-microsoft-edge-158.0.4370.33 \
  /nix/store/sl42rrwr7qfj4zs2d7r8p2bi94cyvd5p-msedgedriver-158.0.4370.33
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- msedgedriver
- microsoft-edge

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- microsoft-edge
- msedgedriver
