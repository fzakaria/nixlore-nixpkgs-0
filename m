From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemmo-installer: drop, pokemmo: init at 32920
Date: Wed, 19 Aug 2026 21:33:57 +0000
Message-ID: <554418.c5348264614@nixpkgs.nixlore.dev>
In-Reply-To: <554418@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418#issuecomment-5348264614
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 554418`
Commit: [`69ed60ec7f5e74ac73e828e48f1bc8d0d855a79c`](https://github.com/NixOS/nixpkgs/commit/69ed60ec7f5e74ac73e828e48f1bc8d0d855a79c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69ed60ec7f5e74ac73e828e48f1bc8d0d855a79c..pull/554418/head))
Merge: [`7d911d1a7936b9874001ac061484e872a82f3107`](https://github.com/NixOS/nixpkgs/commit/7d911d1a7936b9874001ac061484e872a82f3107)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/32304144452/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rjp1va2iq98frq4grmbhz1c0ipvkw4f2-pokemmo-32920
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gp232dvpsdbpjw4rr7mvrh70qic5r91v-pokemmo-32920
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vqr966krr7q76lxasl1xc6wsdsy1g41y-pokemmo-32920
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pokemmo

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pokemmo

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- pokemmo
