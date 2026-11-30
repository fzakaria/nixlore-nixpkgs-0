From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knxd: 0.14.75 -> 0.14.78
Date: Mon, 30 Nov 2026 13:29:08 +0000
Message-ID: <595549.c7279913035@nixpkgs.nixlore.dev>
In-Reply-To: <595549@nixpkgs.nixlore.dev>
References: <595549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595549#issuecomment-7279913035
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595549`
Commit: [`beb41336988608d4c5e4585d2fee49fb3c61e741`](https://github.com/NixOS/nixpkgs/commit/beb41336988608d4c5e4585d2fee49fb3c61e741) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/beb41336988608d4c5e4585d2fee49fb3c61e741..pull/595549/head))
Merge: [`4d302d77e07df5e4c107117d59bff557ea7c021a`](https://github.com/NixOS/nixpkgs/commit/4d302d77e07df5e4c107117d59bff557ea7c021a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46427476501/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vfs8yjhisz887ksvzlkkn7gz2i0gbpfg-knxd-0.14.78
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhf30bfhy2adv3ad45x57hb7wrl5w7ga-knxd-0.14.78
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/acbng7abn1mdc8rwfkcrqhwz4pc49q6w-knxd-0.14.78
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- knxd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- knxd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- knxd
