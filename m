From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oyui: init at 0.2.1
Date: Thu, 25 Jun 2026 06:29:15 +0000
Message-ID: <533020.c4796491279@nixpkgs.nixlore.dev>
In-Reply-To: <533020@nixpkgs.nixlore.dev>
References: <533020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533020#issuecomment-4796491279
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 533020`
Commit: [`c7410cbde4e06c7baf96c19c74633702ffb1f79a`](https://github.com/NixOS/nixpkgs/commit/c7410cbde4e06c7baf96c19c74633702ffb1f79a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7410cbde4e06c7baf96c19c74633702ffb1f79a..pull/533020/head))
Merge: [`765ef699f384cc8c08d4bb3711dd768a89753914`](https://github.com/NixOS/nixpkgs/commit/765ef699f384cc8c08d4bb3711dd768a89753914)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/28150807670/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/j2b1scbcwnd3zjc3v4adbkcg326cbd9z-oyui-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/2qv6073dafdj6xwggdc8hchzsf75qmwf-oyui-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7ln05xfrmvdccdgy80wrh9lmgx3abn2q-oyui-0.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- oyui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- oyui

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- oyui
