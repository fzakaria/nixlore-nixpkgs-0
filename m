From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-vinput: init at 2.4.2
Date: Tue, 01 Dec 2026 10:58:48 +0000
Message-ID: <576811.c7308997008@nixpkgs.nixlore.dev>
In-Reply-To: <576811@nixpkgs.nixlore.dev>
References: <576811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576811#issuecomment-7308997008
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 576811`
Commit: [`c1ea8ed22da60443ced33fafaee3dff9596e7dd1`](https://github.com/NixOS/nixpkgs/commit/c1ea8ed22da60443ced33fafaee3dff9596e7dd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1ea8ed22da60443ced33fafaee3dff9596e7dd1..pull/576811/head))
Merge: [`96bb22e7025833c0afdc9c29d577367e0a7d3ecb`](https://github.com/NixOS/nixpkgs/commit/96bb22e7025833c0afdc9c29d577367e0a7d3ecb)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/46630946585/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/8adx6k35wcvg0glqknksw31q5bkq2v0m-fcitx5-vinput-lite-2.4.2 \
  /nix/store/qsrj8k9gzbbi6x56ncxcva87xzgyyf5a-fcitx5-vinput-2.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/3i0p1giz9ckzk543ilcqrarrp8327p2k-fcitx5-vinput-lite-2.4.2 \
  /nix/store/prp4j6qhv2cxvjg7ayk6lrn9kbrhym0c-fcitx5-vinput-2.4.2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- fcitx5-vinput-lite
- fcitx5-vinput

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- fcitx5-vinput-lite
- fcitx5-vinput
