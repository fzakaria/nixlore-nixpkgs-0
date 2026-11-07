From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carapace-bridge: 1.7.0 -> 1.8.2
Date: Sat, 07 Nov 2026 10:20:02 +0000
Message-ID: <578790.c6705546940@nixpkgs.nixlore.dev>
In-Reply-To: <578790@nixpkgs.nixlore.dev>
References: <578790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578790#issuecomment-6705546940
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 578790`
Commit: [`150a8c854a185ec39ce4cc05c28602ec94d354b3`](https://github.com/NixOS/nixpkgs/commit/150a8c854a185ec39ce4cc05c28602ec94d354b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/150a8c854a185ec39ce4cc05c28602ec94d354b3..pull/578790/head))
Merge: [`35383620621ff1adf62c92bb7a5294d0ad16cebb`](https://github.com/NixOS/nixpkgs/commit/35383620621ff1adf62c92bb7a5294d0ad16cebb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42363255422/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pa6q8dsya3dqh1kr3p20qrwjjjzifklm-carapace-bridge-1.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ql0rdvfc5jqlv1nqhqqh6sh0r3s3cxak-carapace-bridge-1.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pwwwhppkq3nvg2b6smg8z2jkdmnq83il-carapace-bridge-1.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- carapace-bridge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- carapace-bridge

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- carapace-bridge
