From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lethe: 0.8.2 -> 1.0.1
Date: Wed, 11 Nov 2026 11:03:00 +0000
Message-ID: <586513.c6794085482@nixpkgs.nixlore.dev>
In-Reply-To: <586513@nixpkgs.nixlore.dev>
References: <586513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586513#issuecomment-6794085482
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586513`
Commit: [`4b87be63dd8d59e0a9b777f5b854622630c4d739`](https://github.com/NixOS/nixpkgs/commit/4b87be63dd8d59e0a9b777f5b854622630c4d739) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b87be63dd8d59e0a9b777f5b854622630c4d739..pull/586513/head))
Merge: [`231dc5d36a497903e2456251382e63015bccda85`](https://github.com/NixOS/nixpkgs/commit/231dc5d36a497903e2456251382e63015bccda85)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43007652288/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32337y0n83a12lj50f0s2a85cr5rwxr8-lethe-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8pcb1c46m60skl40bb64pfmwsqh87zsr-lethe-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v1gskn1jix2572i8fmc72zgivprd0m50-lethe-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lethe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lethe

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lethe
