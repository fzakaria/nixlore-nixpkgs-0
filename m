From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli-extensions.confcom: 2.3.0 -> 2.4.1
Date: Fri, 30 Oct 2026 06:28:25 +0000
Message-ID: <578861.c6516504435@nixpkgs.nixlore.dev>
In-Reply-To: <578861@nixpkgs.nixlore.dev>
References: <578861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578861#issuecomment-6516504435
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578861`
Commit: [`3e97bf07247ec838018b8ce675ba324d4bbfb7c2`](https://github.com/NixOS/nixpkgs/commit/3e97bf07247ec838018b8ce675ba324d4bbfb7c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e97bf07247ec838018b8ce675ba324d4bbfb7c2..pull/578861/head))
Merge: [`e67e24a03dd5dc676c0ff6dc445962961ac8ccd1`](https://github.com/NixOS/nixpkgs/commit/e67e24a03dd5dc676c0ff6dc445962961ac8ccd1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41014071597/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/48c69mggz4vdnm2fxx4k59x4izrlmij0-python3.14-confcom-2.4.1 \
  /nix/store/8qk99xqgvzd5l2dvg0b2iklwbzw5kpyn-python3.14-confcom-2.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8j68mihvffl95w1p5ff36qw23rhl17r5-python3.14-confcom-2.4.1-dist \
  /nix/store/bddy2qjz0hyghi34dnkwjws376sckj6k-python3.14-confcom-2.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azure-cli-extensions.confcom

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azure-cli-extensions.confcom
