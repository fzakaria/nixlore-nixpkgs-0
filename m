From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cachier: 4.1.0 -> 4.2.0
Date: Sun, 07 Jun 2026 03:04:40 +0000
Message-ID: <528981.c4641255787@nixpkgs.nixlore.dev>
In-Reply-To: <528981@nixpkgs.nixlore.dev>
References: <528981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528981#issuecomment-4641255787
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528981`
Commit: [`432ff0c84d4529074a91c12a035aba6f82fe43fb`](https://github.com/NixOS/nixpkgs/commit/432ff0c84d4529074a91c12a035aba6f82fe43fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/432ff0c84d4529074a91c12a035aba6f82fe43fb..pull/528981/head))
Merge: [`71c8b9ba094b8b3fe079866d543ce435c99eab23`](https://github.com/NixOS/nixpkgs/commit/71c8b9ba094b8b3fe079866d543ce435c99eab23)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27080916411

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528981-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7c54lsgb343dajv0525vbws3nwgyrcd6-python3.13-cachier-4.2.0 \
  /nix/store/62whrp6nhpfy7ggczn40b0j3fi5hbakx-python3.13-cachier-4.2.0-dist \
  /nix/store/3j69lpx41idf7pav0wkv6nnip5vvfi04-python3.14-cachier-4.2.0 \
  /nix/store/y88j9hmm97yx3nnndl6997irskrqf562-python3.14-cachier-4.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528981-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4q0016gb249bn0fvk0jkm58h2ji713b8-python3.13-cachier-4.2.0 \
  /nix/store/ybl443wg3wci15mfiwi5qfxwg1zcxkfz-python3.13-cachier-4.2.0-dist \
  /nix/store/yqj2vkcm7isrw609jd3bfq8ji0my58f6-python3.14-cachier-4.2.0 \
  /nix/store/ccv4ymp4pxy38dr48avcivir2vp9c2bn-python3.14-cachier-4.2.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528981-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ivdzvvmj96606il5m4s71q8wfyf15ap5-python3.13-cachier-4.2.0 \
  /nix/store/gmad8hxrvlqqrqv03y6nkf7vhb6zm3zi-python3.13-cachier-4.2.0-dist \
  /nix/store/95fj4dyxigyam37bwhk58qj86chf04b7-python3.14-cachier-4.2.0 \
  /nix/store/q31kz10pqm5n6r585pp7p3587zfjivr1-python3.14-cachier-4.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528981-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/q3b8486z1npyw38a2xfg59qcv00lzp55-python3.13-cachier-4.2.0 \
  /nix/store/kx499nd04w7p25fxyj2y0677kpq2gfhc-python3.13-cachier-4.2.0-dist \
  /nix/store/dyqjps2lsp7dffqxqc9i198bqrh64brs-python3.14-cachier-4.2.0 \
  /nix/store/bbkcsbhqdwb95iqaq2qfg7zwv0l14nv4-python3.14-cachier-4.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.cachier
- python314Packages.cachier

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.cachier
- python314Packages.cachier

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.cachier
- python314Packages.cachier

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.cachier
- python314Packages.cachier
