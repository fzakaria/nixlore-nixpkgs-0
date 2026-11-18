From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tractor: 5.2.0 -> 5.1.0
Date: Wed, 18 Nov 2026 18:37:56 +0000
Message-ID: <589570.c6987984127@nixpkgs.nixlore.dev>
In-Reply-To: <589570@nixpkgs.nixlore.dev>
References: <589570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589570#issuecomment-6987984127
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589570`
Commit: [`b5fc91516cb22d1168f45cb5848e945bcd482c9e`](https://github.com/NixOS/nixpkgs/commit/b5fc91516cb22d1168f45cb5848e945bcd482c9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5fc91516cb22d1168f45cb5848e945bcd482c9e..pull/589570/head))
Merge: [`eb39cbc931871f5112b604d3b87b9a5dd255e1ad`](https://github.com/NixOS/nixpkgs/commit/eb39cbc931871f5112b604d3b87b9a5dd255e1ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44371337542/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d0r3zq3zdsipa4bqvrpszh4msfqribsl-carburetor-5.1.1 \
  /nix/store/dsafr34s3inlrjagb8a8jflvpzdvidml-tractor-5.1.0-dist \
  /nix/store/7lglmdv0v11g5q508x42450jdchl298v-tractor-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f26iacw64ab89dzihbgmc323g4dyf6js-tractor-5.1.0 \
  /nix/store/l1kqln8yq3a5f8m5kgn7143asnx60cck-tractor-5.1.0-dist \
  /nix/store/ijx4dcb4j6wjgbxqvxb17cwpg2xzlpk4-carburetor-5.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tractor
- carburetor

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tractor
- carburetor
