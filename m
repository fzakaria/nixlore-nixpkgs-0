From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] hmcl: 3.16.3 -> 3.16.4
Date: Fri, 09 Oct 2026 14:12:50 +0000
Message-ID: <572135.c6082657033@nixpkgs.nixlore.dev>
In-Reply-To: <572135@nixpkgs.nixlore.dev>
References: <572135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572135#issuecomment-6082657033
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d69295d`](https://github.com/Defelo/nixpkgs-review-gha/commit/d69295de7f1cc8031fdd7c2e150f951a9ab37aba))

Command: `nixpkgs-review pr 572135`
Commit: [`87cc80171524c9a2962b43e521b7170874c19f43`](https://github.com/NixOS/nixpkgs/commit/87cc80171524c9a2962b43e521b7170874c19f43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87cc80171524c9a2962b43e521b7170874c19f43..pull/572135/head))
Merge: [`9660426dc7495b8c9a96163d9612a100a61f3c86`](https://github.com/NixOS/nixpkgs/commit/9660426dc7495b8c9a96163d9612a100a61f3c86)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/37941620030/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/89b81kf0zlndccwcq5fbwxwsvdlipmhz-hmcl-3.16.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/w3bqaj5mbq45i9n7nshk7xcqdr9fs09r-hmcl-3.16.4
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/zbyc5z9013xhh4i0g0sfpfpwai5n1000-hmcl-3.16.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/xj18c45r3as5iscc1bs9p5kp4xmwwsfj-hmcl-3.16.4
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
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- hmcl
