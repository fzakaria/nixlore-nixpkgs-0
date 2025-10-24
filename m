From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: fix build with Qt 6.10
Date: Fri, 24 Oct 2025 22:34:54 +0000
Message-ID: <455354.c3445117098@nixpkgs.nixlore.dev>
In-Reply-To: <455354@nixpkgs.nixlore.dev>
References: <455354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455354#issuecomment-3445117098
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455354`
Commit: [`efb1e653eb55a4bf54d8b25db16dd4b27eae655f`](https://github.com/NixOS/nixpkgs/commit/efb1e653eb55a4bf54d8b25db16dd4b27eae655f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efb1e653eb55a4bf54d8b25db16dd4b27eae655f..pull/455354/head))
Merge: [`9bd5129e5a5a1ccf33df518848506fdf9ff9f5cd`](https://github.com/NixOS/nixpkgs/commit/9bd5129e5a5a1ccf33df518848506fdf9ff9f5cd)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/18793678697

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455354-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/qp2fza3q08m592zs68ywjpq9x5w2k00y-zeal-0.7.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455354-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/hqxzqmgy65nkfly0pq28yjaags0zkx3m-zeal-0.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zeal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zeal
