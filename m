From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcon-cli: 1.7.7 -> 1.10.0
Date: Mon, 30 Nov 2026 12:26:24 +0000
Message-ID: <595526.c7278439080@nixpkgs.nixlore.dev>
In-Reply-To: <595526@nixpkgs.nixlore.dev>
References: <595526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595526#issuecomment-7278439080
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595526`
Commit: [`0a1b3c50d51102ba45299e69de93e34d9e761387`](https://github.com/NixOS/nixpkgs/commit/0a1b3c50d51102ba45299e69de93e34d9e761387) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a1b3c50d51102ba45299e69de93e34d9e761387..pull/595526/head))
Merge: [`22a88fe3499ed3565876fab3dd15464cf56e11a8`](https://github.com/NixOS/nixpkgs/commit/22a88fe3499ed3565876fab3dd15464cf56e11a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46417706518/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gpkgi5jpqyzyqqd8kz24152dlxlycq2b-rcon-cli-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fz3rn4r8ijkkxhap21m8hj3mqcwh4lb4-rcon-cli-1.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7749cqg28avhi1wnqh3hj9lv24ka4z3f-rcon-cli-1.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rcon-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rcon-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rcon-cli
