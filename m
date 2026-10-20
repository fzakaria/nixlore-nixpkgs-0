From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigen: 2.2.3 -> 2.3.0
Date: Tue, 20 Oct 2026 17:48:48 +0000
Message-ID: <572306.c6297390621@nixpkgs.nixlore.dev>
In-Reply-To: <572306@nixpkgs.nixlore.dev>
References: <572306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572306#issuecomment-6297390621
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572306`
Commit: [`4d13cd6219bc80fd48a300c980944d22586028f3`](https://github.com/NixOS/nixpkgs/commit/4d13cd6219bc80fd48a300c980944d22586028f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d13cd6219bc80fd48a300c980944d22586028f3..pull/572306/head))
Merge: [`9a2c869052192701803cbb026f240f9a25a5edc1`](https://github.com/NixOS/nixpkgs/commit/9a2c869052192701803cbb026f240f9a25a5edc1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39467211667/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41lzzx8ms5glyh1pkfcjm018qippr0vz-antigen-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7h9s4c7mka9nvcsn9gsds2l6hvzpfxxq-antigen-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s9gffvqxnkx8blmxf1cn3l0my6n9rxd8-antigen-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- antigen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- antigen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- antigen
