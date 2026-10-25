From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-nuke: 0.52.0 -> 0.53.0
Date: Sun, 25 Oct 2026 01:58:48 +0000
Message-ID: <576619.c6392207845@nixpkgs.nixlore.dev>
In-Reply-To: <576619@nixpkgs.nixlore.dev>
References: <576619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576619#issuecomment-6392207845
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576619`
Commit: [`4c0315b258857fc59601baaf1b9676393ce383f3`](https://github.com/NixOS/nixpkgs/commit/4c0315b258857fc59601baaf1b9676393ce383f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c0315b258857fc59601baaf1b9676393ce383f3..pull/576619/head))
Merge: [`cff297c7fdac8045b868b7ff1007a2fd62c7bbd8`](https://github.com/NixOS/nixpkgs/commit/cff297c7fdac8045b868b7ff1007a2fd62c7bbd8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40150334224/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bkvq93b1g1jf1pnrh9zpn6k9yxpvlxb3-cloud-nuke-0.53.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jfqh2iqfal2pc9xc5w8pkz75pxylyymi-cloud-nuke-0.53.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r7qjv4ip81d4zacdw02lhrla26fcqphq-cloud-nuke-0.53.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloud-nuke

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloud-nuke

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloud-nuke
