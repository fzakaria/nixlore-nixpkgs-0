From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: 2026.07 -> 2026.10
Date: Fri, 15 May 2026 06:02:56 +0000
Message-ID: <518337.c4457327020@nixpkgs.nixlore.dev>
In-Reply-To: <518337@nixpkgs.nixlore.dev>
References: <518337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518337#issuecomment-4457327020
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on `aarch64-darwin`:

https://github.com/user-attachments/assets/03dec55a-a775-4282-970f-3131c5d5e0b9

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518337`
Commit: [`5c602540df22517252cfb67d1ea9476b8ed678b0`](https://github.com/NixOS/nixpkgs/commit/5c602540df22517252cfb67d1ea9476b8ed678b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c602540df22517252cfb67d1ea9476b8ed678b0..pull/518337/head))
Merge: [`b2f26ffa1b37ce7572a24892cbc1088099004335`](https://github.com/NixOS/nixpkgs/commit/b2f26ffa1b37ce7572a24892cbc1088099004335)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25902835677

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518337-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/7s0y1m1d8dwl43b7w60y115qs7zyq2zz-sourcegit-2026.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518337-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/r14wdw1yhxxvjrvg382p33jkj0ybp2s5-sourcegit-2026.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518337-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/6hyfbb285x4v3r39pa4aqh3xp084wk1w-sourcegit-2026.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518337-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/hhrrylx2n2aw8ldggm38zar4dczn6ah8-sourcegit-2026.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sourcegit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sourcegit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sourcegit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sourcegit
