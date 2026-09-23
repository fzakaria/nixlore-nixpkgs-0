From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkik: 2.2.2 -> 2.2.3
Date: Wed, 23 Sep 2026 17:20:02 +0000
Message-ID: <565875.c5799467948@nixpkgs.nixlore.dev>
In-Reply-To: <565875@nixpkgs.nixlore.dev>
References: <565875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565875#issuecomment-5799467948
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 565875`
Commit: [`b3d7ba3cf74af930afcfc004e0eb4a2a912c16bc`](https://github.com/NixOS/nixpkgs/commit/b3d7ba3cf74af930afcfc004e0eb4a2a912c16bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3d7ba3cf74af930afcfc004e0eb4a2a912c16bc..pull/565875/head))
Merge: [`842a671a0696a1dd3d2f81a451a3e7c9f202c7e1`](https://github.com/NixOS/nixpkgs/commit/842a671a0696a1dd3d2f81a451a3e7c9f202c7e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/35894265740/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vd73wcis3hdhwl7cdg5knpkis6c1r4s2-rkik-2.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bpc7ipjdrshh84q3brcbd52bm79jdkbf-rkik-2.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x252fd2pnfr4fgkc91rnn793xaph7mx6-rkik-2.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rkik

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rkik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rkik
