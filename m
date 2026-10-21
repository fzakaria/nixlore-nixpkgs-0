From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archey4: init at 4.15.0.0
Date: Wed, 21 Oct 2026 00:00:23 +0000
Message-ID: <501813.c6304543376@nixpkgs.nixlore.dev>
In-Reply-To: <501813@nixpkgs.nixlore.dev>
References: <501813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501813#issuecomment-6304543376
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 501813`
Commit: [`45ce3b179475529944253affa7e41d2ac84bca93`](https://github.com/NixOS/nixpkgs/commit/45ce3b179475529944253affa7e41d2ac84bca93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45ce3b179475529944253affa7e41d2ac84bca93..pull/501813/head))
Merge: [`15b6a2cdb0e09f3eb7db9f4301c421e0100e7336`](https://github.com/NixOS/nixpkgs/commit/15b6a2cdb0e09f3eb7db9f4301c421e0100e7336)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39517799683/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qlk7ywsp50izbvks9048g92wcki3ri4q-archey4-4.15.0.0 \
  /nix/store/ps96za4xwv34nb3m93kkpsmg3r2xwz15-archey4-4.15.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3y20cv9mzr44bj80vj9n0k8njn7fa9iv-archey4-4.15.0.0-dist \
  /nix/store/17kj0xm37szxqi1ynfy0wi0s0dwj8mgb-archey4-4.15.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/njxa33mm2h090gx4jjmm8syd3sbk13d7-archey4-4.15.0.0-dist \
  /nix/store/jr9c9dqravh2i16jlln98ckm1w8icgmi-archey4-4.15.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- archey4

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- archey4

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- archey4
