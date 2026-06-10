From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.mod_perl2: add `__darwinAllowLocalNetworking`
Date: Wed, 10 Jun 2026 07:17:14 +0000
Message-ID: <530236.c4667611814@nixpkgs.nixlore.dev>
In-Reply-To: <530236@nixpkgs.nixlore.dev>
References: <530236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530236#issuecomment-4667611814
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`19a7901`](https://github.com/Defelo/nixpkgs-review-gha/commit/19a79016d8320d672b290ee46185540067f241e8))

Command: `nixpkgs-review pr 530236`
Commit: [`26eb89ec07bb99b7acd6bf347da9877206070d89`](https://github.com/NixOS/nixpkgs/commit/26eb89ec07bb99b7acd6bf347da9877206070d89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26eb89ec07bb99b7acd6bf347da9877206070d89..pull/530236/head))
Merge: [`ba410a6f23dc962a29b7c058285541e746062e1f`](https://github.com/NixOS/nixpkgs/commit/ba410a6f23dc962a29b7c058285541e746062e1f)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27259224828/attempts/1

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xfisawkv8452bhnjp2bs78nf431pvlw9-perl5.42.0-GoferTransport-http-1.017-devdoc \
  /nix/store/5hp0m2zhfyp8p5z68rayf9z4kwlcmhkr-perl5.42.0-GoferTransport-http-1.017 \
  /nix/store/7kb9gfgck63igwsbs57rxvrkzj2nbrm4-perl5.42.0-mod_perl-2.0.13 \
  /nix/store/hlbyy6ahr0y6xkn1xl9gwiv24lba18v2-perl5.42.0-mod_perl-2.0.13-devdoc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/aq65zm387md9qd4ff7j8fwph9x4mh558-perl5.42.0-GoferTransport-http-1.017 \
  /nix/store/p2yjlqa4aq2ywaj0iw689knv7wd75cg2-perl5.42.0-mod_perl-2.0.13 \
  /nix/store/7shgbap98rz8knkaas3yx580qin2055n-perl5.42.0-GoferTransport-http-1.017-devdoc \
  /nix/store/45w8vn9zkdnf97ngs5fzknqn3gy3df54-perl5.42.0-mod_perl-2.0.13-devdoc
```
---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)
