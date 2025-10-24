From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgnomeplatform: fix build with qt 6.10
Date: Fri, 24 Oct 2025 22:27:05 +0000
Message-ID: <455370.c3445105709@nixpkgs.nixlore.dev>
In-Reply-To: <455370@nixpkgs.nixlore.dev>
References: <455370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455370#issuecomment-3445105709
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455370`
Commit: [`290f7d59d57fc817f643a30df1eab69efaee25bb`](https://github.com/NixOS/nixpkgs/commit/290f7d59d57fc817f643a30df1eab69efaee25bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/290f7d59d57fc817f643a30df1eab69efaee25bb..pull/455370/head))
Merge: [`2022b70dba1fd7ed9dbc8a055a0f1ae5b38368de`](https://github.com/NixOS/nixpkgs/commit/2022b70dba1fd7ed9dbc8a055a0f1ae5b38368de)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/18793557029

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455370-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/23s96bk59il5j996da1q9ylqalz5lpd7-qgnomeplatform-0.8.4 \
  /nix/store/kmqzp37kk6v0j50kbbizxj4qqa4ffdrv-qgnomeplatform-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455370-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/k8bwpngqksa5p498a14gny6a2naffj0f-qgnomeplatform-0.8.4 \
  /nix/store/jm3m3v7md92iy04y4pczi4xhhm9dabf9-qgnomeplatform-0.8.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- qgnomeplatform
- qgnomeplatform-qt6

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- qgnomeplatform
- qgnomeplatform-qt6
