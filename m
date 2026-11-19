From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: 0.9.6 -> 0.10.0
Date: Thu, 19 Nov 2026 01:11:37 +0000
Message-ID: <589250.c6996565885@nixpkgs.nixlore.dev>
In-Reply-To: <589250@nixpkgs.nixlore.dev>
References: <589250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589250#issuecomment-6996565885
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589250`
Commit: [`cc04eaa3550dac84c1547519a8cd4555df5985e0`](https://github.com/NixOS/nixpkgs/commit/cc04eaa3550dac84c1547519a8cd4555df5985e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc04eaa3550dac84c1547519a8cd4555df5985e0..pull/589250/head))
Merge: [`a20cf746982968a648fbb0ecbac2579679a85749`](https://github.com/NixOS/nixpkgs/commit/a20cf746982968a648fbb0ecbac2579679a85749)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44432946576/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jm61mdxfcg1hf09224dl5argbgkazqyq-kubectl-rook-ceph-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yv3wvvgiz82n75db6fmx75b8083bbgkz-kubectl-rook-ceph-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubectl-rook-ceph

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubectl-rook-ceph

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubectl-rook-ceph
