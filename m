From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source2viewer-cli: 19.2 -> 20.0
Date: Fri, 23 Oct 2026 07:05:44 +0000
Message-ID: <555617.c6359471338@nixpkgs.nixlore.dev>
In-Reply-To: <555617@nixpkgs.nixlore.dev>
References: <555617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555617#issuecomment-6359471338
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555617`
Commit: [`9912c930139a9b65a974decf5b7484e5acb04cb6`](https://github.com/NixOS/nixpkgs/commit/9912c930139a9b65a974decf5b7484e5acb04cb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9912c930139a9b65a974decf5b7484e5acb04cb6..pull/555617/head))
Merge: [`b80575e82580f4adb3a96213983b3b835dd070d1`](https://github.com/NixOS/nixpkgs/commit/b80575e82580f4adb3a96213983b3b835dd070d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39915206093/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qwwglm3mqch8fy412bnxzxj3b5b07slf-source2viewer-cli-20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i73z8iyh6b7xg06xplv2gsy41r2vbhv9-source2viewer-cli-20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- source2viewer-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- source2viewer-cli

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
