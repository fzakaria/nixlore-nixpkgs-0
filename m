From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zashboard: init at 3.4.0
Date: Sat, 21 Mar 2026 02:16:55 +0000
Message-ID: <480306.c4101854121@nixpkgs.nixlore.dev>
In-Reply-To: <480306@nixpkgs.nixlore.dev>
References: <480306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480306#issuecomment-4101854121
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#480306](https://github.com/NixOS/nixpkgs/pull/480306)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480306`
Commit: [`8cac6dcedd9d0985bd89a743f0726be63537042f`](https://github.com/NixOS/nixpkgs/commit/8cac6dcedd9d0985bd89a743f0726be63537042f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cac6dcedd9d0985bd89a743f0726be63537042f..pull/480306/head))
Merge: [`04f7490f2d0d8cf0586932ca15903059d778cca1`](https://github.com/NixOS/nixpkgs/commit/04f7490f2d0d8cf0586932ca15903059d778cca1)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/23369744234

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480306-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/j3knyycwn69dqwybsp40rnn708c6nkfr-zashboard-2.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480306-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/m1p1j4pdza167m3qwj7ia4n3bvyqhfh2-zashboard-2.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480306-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/afs95q28r1sspls91ndlrms1l59gwb1j-zashboard-2.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480306-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/d9cp8q6i5jfcj92ni8d4m4xm8qg8acxa-zashboard-2.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zashboard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zashboard

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zashboard

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zashboard
