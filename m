From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbeaker-cli: 44.0.5 -> 44.1.10
Date: Wed, 25 Nov 2026 08:17:31 +0000
Message-ID: <592768.c7156845320@nixpkgs.nixlore.dev>
In-Reply-To: <592768@nixpkgs.nixlore.dev>
References: <592768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592768#issuecomment-7156845320
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 592768`
Commit: [`2a1a16a7075a98530d445af2ef91ba5f39276c12`](https://github.com/NixOS/nixpkgs/commit/2a1a16a7075a98530d445af2ef91ba5f39276c12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a1a16a7075a98530d445af2ef91ba5f39276c12..pull/592768/head))
Merge: [`3c447aa657a727b838b29f3dd8facfa163636785`](https://github.com/NixOS/nixpkgs/commit/3c447aa657a727b838b29f3dd8facfa163636785)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/45574036675/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/0mvl378gp3xb7y5k8km65gq49m2xmkrn-gitbeaker-cli-44.1.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/1v8z3zjmwzcqdyv86mv85a57p0vd3zcg-gitbeaker-cli-44.1.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/m717i2gl4a0caq9q19iww9m7jjxna2ph-gitbeaker-cli-44.1.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitbeaker-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitbeaker-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitbeaker-cli
