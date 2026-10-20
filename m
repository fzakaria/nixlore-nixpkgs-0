From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnun: init at 1.6
Date: Tue, 20 Oct 2026 23:36:42 +0000
Message-ID: <493497.c6304231245@nixpkgs.nixlore.dev>
In-Reply-To: <493497@nixpkgs.nixlore.dev>
References: <493497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493497#issuecomment-6304231245
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 493497`
Commit: [`2f6f0d2bd7d2c37765470c54780f8beddfc55b98`](https://github.com/NixOS/nixpkgs/commit/2f6f0d2bd7d2c37765470c54780f8beddfc55b98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f6f0d2bd7d2c37765470c54780f8beddfc55b98..pull/493497/head))
Merge: [`b58643740ae820bc3f461d2fc66b61374b4721b7`](https://github.com/NixOS/nixpkgs/commit/b58643740ae820bc3f461d2fc66b61374b4721b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39515487130/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h6k6r4mzyzajsffjswf4kpkwxnxd6gwa-gnun-1.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qi8vrwziq09hnnbk25fac8wacgic43r6-gnun-1.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v6sxcy70q8c0w7dc74349ark6rz9zwbg-gnun-1.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gnun

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gnun

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gnun
