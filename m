From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiff-backup: add optional dependencies
Date: Wed, 30 Sep 2026 15:55:18 +0000
Message-ID: <568714.c5914856958@nixpkgs.nixlore.dev>
In-Reply-To: <568714@nixpkgs.nixlore.dev>
References: <568714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568714#issuecomment-5914856958
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 568714`
Commit: [`8be9dc9f2cdf3e0b94ea5a58a124069b9544cba9`](https://github.com/NixOS/nixpkgs/commit/8be9dc9f2cdf3e0b94ea5a58a124069b9544cba9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8be9dc9f2cdf3e0b94ea5a58a124069b9544cba9..pull/568714/head))
Merge: [`f5b5e3fe1153d0c645b278088236bbdec5cd4170`](https://github.com/NixOS/nixpkgs/commit/f5b5e3fe1153d0c645b278088236bbdec5cd4170)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/36739589627/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/hczylq8vsv25lrl3fy2p7dnldf286ipb-rdiff-backup-2.2.6 \
  /nix/store/dq51w385yacg8dhzdy4ijwnp88pp447s-rdiff-backup-2.2.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/90jc7yf7ifv1vpnhgwp5cs44rr3c6azx-rdiff-backup-2.2.6 \
  /nix/store/fp81pwjv8y7860k5wnx2609f1bigxcqx-rdiff-backup-2.2.6-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rdiff-backup

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rdiff-backup

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- rdiff-backup
