From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsboat: fix build on darwin, use mkDerivation/cargoSetupHook
Date: Tue, 07 Oct 2025 15:01:17 +0000
Message-ID: <449525.c3377321557@nixpkgs.nixlore.dev>
In-Reply-To: <449525@nixpkgs.nixlore.dev>
References: <449525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449525#issuecomment-3377321557
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449525`
Commit: [`fb95726ca9b99a2e290cd6875efe866732dfa382`](https://github.com/NixOS/nixpkgs/commit/fb95726ca9b99a2e290cd6875efe866732dfa382) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb95726ca9b99a2e290cd6875efe866732dfa382..pull/449525/head))
Merge: [`6111a1751fc10f704e526655464292b5a9021a3f`](https://github.com/NixOS/nixpkgs/commit/6111a1751fc10f704e526655464292b5a9021a3f)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/18316228312

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449525-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/qs062q7dqxwmb3ab4gma2n2b8amhgc96-newsboat-2.41
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449525-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/0j0kpaabz98fmfc1058agyps0vmxf6ny-newsboat-2.41
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449525-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/qrcz8pyhx66nf3nl5rrsikz0dxcka6fh-newsboat-2.41
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449525-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/wjlps3r6drv4n5aqn7r1g73g4x4774yr-newsboat-2.41
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- newsboat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- newsboat

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- newsboat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- newsboat
