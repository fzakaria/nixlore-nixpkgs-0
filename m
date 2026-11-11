From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payload-dumper-go: 2.0.0 -> 2.1.0
Date: Wed, 11 Nov 2026 14:32:13 +0000
Message-ID: <584557.c6798590645@nixpkgs.nixlore.dev>
In-Reply-To: <584557@nixpkgs.nixlore.dev>
References: <584557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584557#issuecomment-6798590645
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584557`
Commit: [`77d38a02e06afd276a1e6cc1016bf03afd739059`](https://github.com/NixOS/nixpkgs/commit/77d38a02e06afd276a1e6cc1016bf03afd739059) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77d38a02e06afd276a1e6cc1016bf03afd739059..pull/584557/head))
Merge: [`7a05c21a530daaa065da8e1efbf23e03ec98357a`](https://github.com/NixOS/nixpkgs/commit/7a05c21a530daaa065da8e1efbf23e03ec98357a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43037562543/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgnlh5z9wr8cxz2av5syp38a2nh0y81q-payload-dumper-go-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8jg69ldrw6nx542wn2ls4hkq29g2qp6z-payload-dumper-go-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c1ghq1vq21gc7jf1bbr9km8iqcnlqcqn-payload-dumper-go-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- payload-dumper-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- payload-dumper-go

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- payload-dumper-go
