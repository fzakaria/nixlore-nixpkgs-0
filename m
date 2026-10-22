From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarlz: 0.30 -> 0.33
Date: Thu, 22 Oct 2026 06:02:56 +0000
Message-ID: <572310.c6333951790@nixpkgs.nixlore.dev>
In-Reply-To: <572310@nixpkgs.nixlore.dev>
References: <572310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572310#issuecomment-6333951790
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572310`
Commit: [`1fd36c73165cc7c5ce237bfb222ded8cc58d772b`](https://github.com/NixOS/nixpkgs/commit/1fd36c73165cc7c5ce237bfb222ded8cc58d772b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1fd36c73165cc7c5ce237bfb222ded8cc58d772b..pull/572310/head))
Merge: [`6a571f26af96859496c60999c608fc3766b1643d`](https://github.com/NixOS/nixpkgs/commit/6a571f26af96859496c60999c608fc3766b1643d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39466171869/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5y8b61pyi914mdrc7v739d7mlkscarfk-tarlz-0.31-man \
  /nix/store/crx4wi5zk2dgdm4n73fhmqkrwmd2cghd-tarlz-0.31-info \
  /nix/store/0s3b9wpl19wsq9zmxs3h2hxrcz1qp5pv-tarlz-0.31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zsyyyz32sgy61h9nac30pi14j76918zm-tarlz-0.31-info \
  /nix/store/a51m6irszc8ni1k0d1zfnpw7l775jxqa-tarlz-0.31-man \
  /nix/store/6m4b79r9705bgip3811v0y3rkc29zxw3-tarlz-0.31
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8wl9pwivdwnsrgwfyv3wq49sdc4s0kmy-tarlz-0.31 \
  /nix/store/x4lvay9xpqj9ii6xk4mn4mzkidcxh0pf-tarlz-0.31-man \
  /nix/store/c8ldjwp02rm8v7mm5w5nlfmn414nalfp-tarlz-0.31-info
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tarlz

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tarlz

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tarlz
