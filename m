From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapgoose: 0.5.3 -> 0.5.5
Date: Fri, 23 Oct 2026 02:33:13 +0000
Message-ID: <559338.c6355992607@nixpkgs.nixlore.dev>
In-Reply-To: <559338@nixpkgs.nixlore.dev>
References: <559338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559338#issuecomment-6355992607
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559338`
Commit: [`c4a9841bfc1ad898ff585d584780a6404b8864a4`](https://github.com/NixOS/nixpkgs/commit/c4a9841bfc1ad898ff585d584780a6404b8864a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4a9841bfc1ad898ff585d584780a6404b8864a4..pull/559338/head))
Merge: [`d5da2f75d420f5cf3e6bb7cc496952a80dc237f4`](https://github.com/NixOS/nixpkgs/commit/d5da2f75d420f5cf3e6bb7cc496952a80dc237f4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39889658460/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lc0wx8zqx1bicyfkrd6ylhdjl2qgrnni-imapgoose-0.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b936fgsdmbd7y2lcdhmp8rgiy5pk9zvy-imapgoose-0.5.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hbiw1p8kn6mxg1wmng99djgbcc10bs4z-imapgoose-0.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- imapgoose

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- imapgoose

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- imapgoose
