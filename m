From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sftool: 0.2.5 -> 0.2.7
Date: Sat, 21 Nov 2026 22:43:35 +0000
Message-ID: <591202.c7070382464@nixpkgs.nixlore.dev>
In-Reply-To: <591202@nixpkgs.nixlore.dev>
References: <591202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591202#issuecomment-7070382464
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591202`
Commit: [`a831454fb83a60c511bcb82fc3c43e8c19193af1`](https://github.com/NixOS/nixpkgs/commit/a831454fb83a60c511bcb82fc3c43e8c19193af1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a831454fb83a60c511bcb82fc3c43e8c19193af1..pull/591202/head))
Merge: [`29af78e6dafd13ffcfc4b725e6451acb7fc22e35`](https://github.com/NixOS/nixpkgs/commit/29af78e6dafd13ffcfc4b725e6451acb7fc22e35)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44957090672/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dg5dbr5pfnd9prpx4c967lzw4wmkxix3-sftool-0.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/abkcp90vmbm61mc503d0vgjfvx15vl60-sftool-0.2.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p0szq5ymk8n3dqjd8wfwy7925sfmrr3f-sftool-0.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sftool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sftool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sftool
