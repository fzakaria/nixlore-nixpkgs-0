From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar64: init at 1.32.263
Date: Sun, 21 Sep 2025 09:56:59 +0000
Message-ID: <436298.c3315887360@nixpkgs.nixlore.dev>
In-Reply-To: <436298@nixpkgs.nixlore.dev>
References: <436298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436298#issuecomment-3315887360
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436298`
Commit: [`112218f0b2a736c8112d4815286b5477100f2dc8`](https://github.com/NixOS/nixpkgs/commit/112218f0b2a736c8112d4815286b5477100f2dc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/112218f0b2a736c8112d4815286b5477100f2dc8..pull/436298/head))
Merge: [`8aa91276fd0b58f210dfbd4087572a6426eba91a`](https://github.com/NixOS/nixpkgs/commit/8aa91276fd0b58f210dfbd4087572a6426eba91a)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/17892002937

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436298-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/l5k36b46kqkp4zswmjp0whrpdhmh5208-oscar64-1.32.263
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-436298-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/pw931gmmqam8s670bw3dla4hab9gm2vl-oscar64-1.32.263
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-436298-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/8qysxsqqdlni8qa4l407g32k7ayvjxlh-oscar64-1.32.263
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oscar64

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oscar64

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oscar64
