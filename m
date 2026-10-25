From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketch: 0.18.1 -> 0.21.0
Date: Sun, 25 Oct 2026 02:35:30 +0000
Message-ID: <576267.c6392519646@nixpkgs.nixlore.dev>
In-Reply-To: <576267@nixpkgs.nixlore.dev>
References: <576267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576267#issuecomment-6392519646
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576267`
Commit: [`99a0fd0daced634cfc94317afd6850d5578d2a8b`](https://github.com/NixOS/nixpkgs/commit/99a0fd0daced634cfc94317afd6850d5578d2a8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99a0fd0daced634cfc94317afd6850d5578d2a8b..pull/576267/head))
Merge: [`4a33afb221b1a0b95d1d8099365c5996e1f97718`](https://github.com/NixOS/nixpkgs/commit/4a33afb221b1a0b95d1d8099365c5996e1f97718)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40154589489/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68zs9mnk8vgr8y3r5lmh4pcknvl0n9jh-ketch-0.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0w7132dlag1g8475nz4bsbysjzm7bvhr-ketch-0.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ketch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ketch

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ketch
