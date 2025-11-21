From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyfetch: 2.0.4 -> 2.0.5
Date: Fri, 21 Nov 2025 17:24:59 +0000
Message-ID: <463813.c3563979823@nixpkgs.nixlore.dev>
In-Reply-To: <463813@nixpkgs.nixlore.dev>
References: <463813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463813#issuecomment-3563979823
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463813`
Commit: [`12b50694c5d3d755ef53b9f1b41d4d9201aeb0e4`](https://github.com/NixOS/nixpkgs/commit/12b50694c5d3d755ef53b9f1b41d4d9201aeb0e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12b50694c5d3d755ef53b9f1b41d4d9201aeb0e4..pull/463813/head))
Merge: [`d6fcd8eba75eab8ee9f78b875e17520403b946bd`](https://github.com/NixOS/nixpkgs/commit/d6fcd8eba75eab8ee9f78b875e17520403b946bd)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19578051885

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463813-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ppihd8pap8knflb1lzvzmmiirlczkv2c-hyfetch-2.0.5 \
  /nix/store/knbw43603sngpadv70mhzd9kw7fsblcb-hyfetch-2.0.5-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463813-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h3xxrs4rwm64gqmb8sv91l7bdksfh25i-hyfetch-2.0.5 \
  /nix/store/0nk3qbbcplcvpi7mrg30z1why7ym9bqh-hyfetch-2.0.5-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463813-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cank9qq5r8ljb9l13cwxyrzj2jv9sb0h-hyfetch-2.0.5 \
  /nix/store/nfhwrwxq56gb4hdkm2zgr146z5pd923g-hyfetch-2.0.5-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463813-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1h6rd8m4vpzm2xvb15mhfvskfphck3v3-hyfetch-2.0.5 \
  /nix/store/31ckj64l38bxwp5nba5dhhbv1ba812zf-hyfetch-2.0.5-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man
