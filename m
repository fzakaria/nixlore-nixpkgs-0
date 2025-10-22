From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.asyncer: 0.0.9 -> 0.0.10
Date: Wed, 22 Oct 2025 22:48:23 +0000
Message-ID: <454698.c3434446758@nixpkgs.nixlore.dev>
In-Reply-To: <454698@nixpkgs.nixlore.dev>
References: <454698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454698#issuecomment-3434446758
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454698`
Commit: [`a2f52f4cca4851511b74cc88540964fe2dac7256`](https://github.com/NixOS/nixpkgs/commit/a2f52f4cca4851511b74cc88540964fe2dac7256) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2f52f4cca4851511b74cc88540964fe2dac7256..pull/454698/head))
Merge: [`fb869deaf6b7705f07ada1e4dc5e12919ea26fc0`](https://github.com/NixOS/nixpkgs/commit/fb869deaf6b7705f07ada1e4dc5e12919ea26fc0)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18731643927

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454698-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/14fcngcndcyhd704l14w5m2llxs79fxw-python3.12-asyncer-0.0.10 \
  /nix/store/jxmdy4xli3yzjk6v59ag177lb7m7qipi-python3.12-asyncer-0.0.10-dist \
  /nix/store/v8vssazcchwxfa1kv0gzbklfap73w1ls-python3.13-asyncer-0.0.10 \
  /nix/store/l0fi9h12db5747h6drh3hsc70v4h755j-python3.13-asyncer-0.0.10-dist \
  /nix/store/g5bjaaxbx4qgcnd8vngzifagmyx6279a-python3.13-rembg-2.0.67 \
  /nix/store/ikdpbjc5w22ky6k2mbgk0ajd32rc9gl3-python3.13-rembg-2.0.67-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454698-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c8msk4gqz3k0pl2qafkn3zqj7ibajcw7-python3.12-asyncer-0.0.10 \
  /nix/store/b5jpjp6dv2w3nfrf234vdag0qc7svr6p-python3.12-asyncer-0.0.10-dist \
  /nix/store/phnnzi5d5vc2c04j5va7qpq60x6gnnfq-python3.13-asyncer-0.0.10 \
  /nix/store/nmhzqlj45wysh6w8dm61fhi5mp7a9mpr-python3.13-asyncer-0.0.10-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454698-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ys5bspkc0mlh0y5ch9myzwcc3jdira1i-python3.12-asyncer-0.0.10 \
  /nix/store/hffppgazqsvd9gaq3b8wlrzscvk87dl0-python3.12-asyncer-0.0.10-dist \
  /nix/store/vvhjvhncrwvv6x3gqhvwsv2422m2bpzw-python3.13-asyncer-0.0.10 \
  /nix/store/w0jjg5j4sqirdlv91viijx34vv2kmh54-python3.13-asyncer-0.0.10-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454698-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2b4pi5kjcsxgva2cb749y8gsxr7n0h1d-python3.12-asyncer-0.0.10 \
  /nix/store/f1gkv24zplps89a48vmlvqwq6cqpgb17-python3.12-asyncer-0.0.10-dist \
  /nix/store/c64p3irj74dfh1x5zfmjywdi4isnm0d5-python3.13-asyncer-0.0.10 \
  /nix/store/fr3s24618ndycscafp00r2gsywan81pk-python3.13-asyncer-0.0.10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist
- rembg
- rembg.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist
