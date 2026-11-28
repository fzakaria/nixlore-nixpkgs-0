From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbirds: 1.7.0 -> 1.8.0
Date: Sat, 28 Nov 2026 12:16:12 +0000
Message-ID: <594541.c7239110488@nixpkgs.nixlore.dev>
In-Reply-To: <594541@nixpkgs.nixlore.dev>
References: <594541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594541#issuecomment-7239110488
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594541`
Commit: [`d558bc10f0758a7f651ca32338e4a3e4242c8b1b`](https://github.com/NixOS/nixpkgs/commit/d558bc10f0758a7f651ca32338e4a3e4242c8b1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d558bc10f0758a7f651ca32338e4a3e4242c8b1b..pull/594541/head))
Merge: [`c9719d588ffebfa350cab3bdee3c0d5b41d45cba`](https://github.com/NixOS/nixpkgs/commit/c9719d588ffebfa350cab3bdee3c0d5b41d45cba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143316433/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10sd6kd17gxjmhn0hk82zgxaf97bl1mk-cbirds-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cwv3ngsvyyz84bbqdy3r4nmwh9qyma95-cbirds-1.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4ba9gqp36819fd8ag55pvihify4p12b-cbirds-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cbirds

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cbirds

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cbirds
