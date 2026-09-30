From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: 2025.6.1 -> 2026.8.1
Date: Wed, 30 Sep 2026 11:52:01 +0000
Message-ID: <548416.r5365795861@nixpkgs.nixlore.dev>
In-Reply-To: <548416@nixpkgs.nixlore.dev>
References: <548416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548416#pullrequestreview-5365795861
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

## :white_check_mark: `nixpkgs-review` result for [#548416](https://github.com/NixOS/nixpkgs/pull/548416)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 548416`
Commit: [`5025740410ac725c51d296b225f918c61f10d7bf`](https://github.com/NixOS/nixpkgs/commit/5025740410ac725c51d296b225f918c61f10d7bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5025740410ac725c51d296b225f918c61f10d7bf..pull/548416/head))
Merge: [`3ff3e6a1118a904ba4a72368d9b27da92ddbe83d`](https://github.com/NixOS/nixpkgs/commit/3ff3e6a1118a904ba4a72368d9b27da92ddbe83d)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/36708411291/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/4y9d5ibzll38wpch4kqhczjn9z1i2jab-yaak-2026.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/ikcfravydfxwlm42n7zbrbnz281y9dac-yaak-2026.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/q5ng19nnw1vmpgbi9imb6sqbpydbvyms-yaak-2026.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaak

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaak

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yaak

Reviewed-by: ShowhyT <ShowhyT@users.noreply.github.com>
