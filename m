From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.philips-sonicare-ble: init at 0.32.1, home-assistant-custom-lovelace-modules.toothbrush-card: init at 0.38.0
Date: Wed, 04 Nov 2026 16:47:00 +0000
Message-ID: <582493.c6636446771@nixpkgs.nixlore.dev>
In-Reply-To: <582493@nixpkgs.nixlore.dev>
References: <582493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582493#issuecomment-6636446771
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 582493`
Commit: [`41ed3516a55b86bf9b2f2169c8fa5d16c0b14b3e`](https://github.com/NixOS/nixpkgs/commit/41ed3516a55b86bf9b2f2169c8fa5d16c0b14b3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41ed3516a55b86bf9b2f2169c8fa5d16c0b14b3e..pull/582493/head))
Merge: [`25946cafd9e5eeb5f7f8af4291749d5154c419dd`](https://github.com/NixOS/nixpkgs/commit/25946cafd9e5eeb5f7f8af4291749d5154c419dd)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41869165069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/rcnvfjwsqqh6cf66m0wzy9vf01722s97-python3.14-mtheli-philips_sonicare_ble-0.32.1 \
  /nix/store/3krmi9i6wnghlyfwr1h22wgd4q4wapis-toothbrush-card-0.38.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/lclr7i5wgzw2gggjnzn3ap2k6zfhrd3n-toothbrush-card-0.38.0 \
  /nix/store/skrj640v6nmss4p293351scxjqv7zb65-python3.14-mtheli-philips_sonicare_ble-0.32.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ad7qlh3ca5ackpipm6xvxcyq3257nahy-toothbrush-card-0.38.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- home-assistant-custom-lovelace-modules.toothbrush-card
- home-assistant-custom-components.philips-sonicare-ble

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- home-assistant-custom-lovelace-modules.toothbrush-card
- home-assistant-custom-components.philips-sonicare-ble

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.toothbrush-card
