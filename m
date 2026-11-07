From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent-cli: 4.79.0 -> 4.82.0
Date: Sat, 07 Nov 2026 10:24:59 +0000
Message-ID: <578756.c6705591483@nixpkgs.nixlore.dev>
In-Reply-To: <578756@nixpkgs.nixlore.dev>
References: <578756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578756#issuecomment-6705591483
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 578756`
Commit: [`df4d78b23d753979dda021955e97a112629e7d91`](https://github.com/NixOS/nixpkgs/commit/df4d78b23d753979dda021955e97a112629e7d91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df4d78b23d753979dda021955e97a112629e7d91..pull/578756/head))
Merge: [`a47cb4a3da8c10d571a1eb1a31f388496b11bb0b`](https://github.com/NixOS/nixpkgs/commit/a47cb4a3da8c10d571a1eb1a31f388496b11bb0b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42363539412/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/78crqj0170gw4kbdsb2kg044j0ia3a4b-confluent-cli-4.82.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9i2j8a5z2wn36305bqnxny4xa39622hi-confluent-cli-4.82.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4lr0v503d4amx93zmvk4cambn2gpl3kj-confluent-cli-4.82.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- confluent-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- confluent-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- confluent-cli
