From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seq-cli: 2026.1.02662 -> 2026.2.02674
Date: Tue, 24 Nov 2026 20:58:19 +0000
Message-ID: <592588.c7144302372@nixpkgs.nixlore.dev>
In-Reply-To: <592588@nixpkgs.nixlore.dev>
References: <592588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592588#issuecomment-7144302372
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592588`
Commit: [`01b1eb4cd6c01b75cfc279f6c5b828f632f2f607`](https://github.com/NixOS/nixpkgs/commit/01b1eb4cd6c01b75cfc279f6c5b828f632f2f607) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01b1eb4cd6c01b75cfc279f6c5b828f632f2f607..pull/592588/head))
Merge: [`d99674e55245a99a9457a48847138bdb178fbc33`](https://github.com/NixOS/nixpkgs/commit/d99674e55245a99a9457a48847138bdb178fbc33)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45482379983/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ak78bngjmv892wki94mc8wm7nfs06fjq-seq-cli-2026.2.02674
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/95hpg61gy5aq91f041mshw3p2nbzcm36-seq-cli-2026.2.02674
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seq-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- seq-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- seq-cli
