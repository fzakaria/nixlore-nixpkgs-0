From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] hmcl: 3.9.1 -> 3.9.2
Date: Thu, 15 Jan 2026 02:47:42 +0000
Message-ID: <480235.c3752637808@nixpkgs.nixlore.dev>
In-Reply-To: <480235@nixpkgs.nixlore.dev>
References: <480235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480235#issuecomment-3752637808
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480235`
Commit: [`f46af6ed7906dc8c4bd865ea36d900bc0648efbd`](https://github.com/NixOS/nixpkgs/commit/f46af6ed7906dc8c4bd865ea36d900bc0648efbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f46af6ed7906dc8c4bd865ea36d900bc0648efbd..pull/480235/head))
Merge: [`9459da5493a96cd8cb4be309d6a4fb2899b9778f`](https://github.com/NixOS/nixpkgs/commit/9459da5493a96cd8cb4be309d6a4fb2899b9778f)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/21017518553

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480235-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/7d4f5k04y2zlhpbjg43s3vi4bhvsnvkp-hmcl-3.9.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480235-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/yjrkfv9i2z2h490jlsdkb29rb2j11aw6-hmcl-3.9.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480235-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/6ggbb88ilgkdrndrbn05aw8vq86fss80-hmcl-3.9.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480235-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/nswwr1vsh8kc985pqyggswfr7c4c8wcb-hmcl-3.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl
