From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civo: 1.6.0 -> 1.6.1
Date: Sun, 15 Nov 2026 00:26:35 +0000
Message-ID: <588008.c6886570419@nixpkgs.nixlore.dev>
In-Reply-To: <588008@nixpkgs.nixlore.dev>
References: <588008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588008#issuecomment-6886570419
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588008`
Commit: [`bb3f9f4711ae29e86b33b6a30214077bf32ec518`](https://github.com/NixOS/nixpkgs/commit/bb3f9f4711ae29e86b33b6a30214077bf32ec518) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb3f9f4711ae29e86b33b6a30214077bf32ec518..pull/588008/head))
Merge: [`be3db957b69c187afc60821ffcaf24546f119c61`](https://github.com/NixOS/nixpkgs/commit/be3db957b69c187afc60821ffcaf24546f119c61)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43657194934/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vx40g7w0s5whgdvb2rbr1wki4a3314l0-civo-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4910q1cnzz1p415nvxf5vk6v3m61j1ri-civo-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/psn6agf0c859wn937y8vk0k1ir6vvfy0-civo-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- civo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- civo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- civo
