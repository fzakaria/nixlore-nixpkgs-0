From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-ostree: 2026.1 -> 2026.3
Date: Sun, 25 Oct 2026 04:52:11 +0000
Message-ID: <529645.c6393627439@nixpkgs.nixlore.dev>
In-Reply-To: <529645@nixpkgs.nixlore.dev>
References: <529645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529645#issuecomment-6393627439
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 529645`
Commit: [`d1e121aee26a3bd12887856588d5310a44e7ada8`](https://github.com/NixOS/nixpkgs/commit/d1e121aee26a3bd12887856588d5310a44e7ada8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1e121aee26a3bd12887856588d5310a44e7ada8..pull/529645/head))
Merge: [`f3230b89e24f3bb7d6350d8716592a8b18222ebd`](https://github.com/NixOS/nixpkgs/commit/f3230b89e24f3bb7d6350d8716592a8b18222ebd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40162840245/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bqbly1ypm4a2jnd40s51rxppjar82bpb-rpm-ostree-2026.3-dev \
  /nix/store/2h9w6nffp6nxggd4nj3rly0nnq4dxkds-rpm-ostree-2026.3-man \
  /nix/store/yinja7x9a1ix0zr8ndxv6jg6bm8dwv6p-rpm-ostree-2026.3 \
  /nix/store/zq6d334ay1gn08ajqpwjqyqq72dkcc1k-rpm-ostree-2026.3-devdoc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8r75042fp2dwfn0db5c0zpmhbqi47rxv-rpm-ostree-2026.3-man \
  /nix/store/sr8ks3q74xqqnx0yqpbwn0ldn12qcyf3-rpm-ostree-2026.3-dev \
  /nix/store/h6nkam2f0p84qh515zixdxvkj50z3v6b-rpm-ostree-2026.3 \
  /nix/store/bcic3p60r6mmvvfdwb0n2fyigaj32awg-rpm-ostree-2026.3-devdoc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rpm-ostree

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rpm-ostree
