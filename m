From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arkade: 0.11.116 -> 0.12.0
Date: Fri, 23 Oct 2026 11:50:52 +0000
Message-ID: <552683.c6364211966@nixpkgs.nixlore.dev>
In-Reply-To: <552683@nixpkgs.nixlore.dev>
References: <552683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552683#issuecomment-6364211966
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552683`
Commit: [`060df09f2e8b19ab90d4995516e452c828c57258`](https://github.com/NixOS/nixpkgs/commit/060df09f2e8b19ab90d4995516e452c828c57258) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/060df09f2e8b19ab90d4995516e452c828c57258..pull/552683/head))
Merge: [`ee106cdf7df06c3661931d6b5f09691075c2aaac`](https://github.com/NixOS/nixpkgs/commit/ee106cdf7df06c3661931d6b5f09691075c2aaac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39947008307/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynksgjqd1wanisgbd8zifsx5k4wk2s1c-arkade-0.11.132
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7g7rpjnyw4anqigb2wrv8r4kwmzp2gh-arkade-0.11.132
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bpqclbsqxawz5zqqy24q7h6pf254nb76-arkade-0.11.132
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arkade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- arkade

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- arkade
