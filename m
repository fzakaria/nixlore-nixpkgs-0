From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpt-rp1-py: 0.1.19 -> 0.1.20
Date: Tue, 20 Oct 2026 02:51:00 +0000
Message-ID: <575116.c6282196707@nixpkgs.nixlore.dev>
In-Reply-To: <575116@nixpkgs.nixlore.dev>
References: <575116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575116#issuecomment-6282196707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575116`
Commit: [`de909ea6995f67060ce6b467547c605b42ddeb32`](https://github.com/NixOS/nixpkgs/commit/de909ea6995f67060ce6b467547c605b42ddeb32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de909ea6995f67060ce6b467547c605b42ddeb32..pull/575116/head))
Merge: [`c4c1fb7174d1baf381a2f7527c0768e95c87c282`](https://github.com/NixOS/nixpkgs/commit/c4c1fb7174d1baf381a2f7527c0768e95c87c282)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39359999260/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mmnaax5jizrvq17aggc4whk72583cnns-dpt-rp1-py-0.1.20 \
  /nix/store/hkvc4sa9rbz08618d1ivfckss3p8mhqp-dpt-rp1-py-0.1.20-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxds4kqh38p9v6dpj0pbsmi8w4qjbgqs-dpt-rp1-py-0.1.20 \
  /nix/store/wqks0g89rqbywi5n1kvfxqhy0dhi7vc1-dpt-rp1-py-0.1.20-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/090hblc864rsz539ypaah9qck03gy497-dpt-rp1-py-0.1.20-dist \
  /nix/store/ypw2cajjvm1pqp6rqpgi2ynfb3d55yvq-dpt-rp1-py-0.1.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dpt-rp1-py

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dpt-rp1-py

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dpt-rp1-py
