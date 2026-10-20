From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: init at 0.4.3
Date: Tue, 20 Oct 2026 01:49:18 +0000
Message-ID: <504917.c6281433120@nixpkgs.nixlore.dev>
In-Reply-To: <504917@nixpkgs.nixlore.dev>
References: <504917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504917#issuecomment-6281433120
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 504917`
Commit: [`512487847776d1b29c3fd1d5289690e5645ca701`](https://github.com/NixOS/nixpkgs/commit/512487847776d1b29c3fd1d5289690e5645ca701) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/512487847776d1b29c3fd1d5289690e5645ca701..pull/504917/head))
Merge: [`bc5fdd0aa3df749b4a78e5261619ed6615ca9b3d`](https://github.com/NixOS/nixpkgs/commit/bc5fdd0aa3df749b4a78e5261619ed6615ca9b3d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39354822570/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b10g000na4lsln56dx4wij4bljf03fs8-miasma-0.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fq9gm92s9sgb9nba2qzm893vw0y7wibz-miasma-0.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qla8l1yxhbs7dmg1h98b7acnc2mx3ks9-miasma-0.4.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miasma

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miasma

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- miasma
