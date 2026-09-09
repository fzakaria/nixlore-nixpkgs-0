From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbedit: preserve code signature by stripping APFS stream files
Date: Wed, 09 Sep 2026 09:59:17 +0000
Message-ID: <561545.c5600016727@nixpkgs.nixlore.dev>
In-Reply-To: <561545@nixpkgs.nixlore.dev>
References: <561545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561545#issuecomment-5600016727
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#561545](https://github.com/NixOS/nixpkgs/pull/561545)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 561545`
Commit: [`06b004173066220f65835a824f2fcff009dea066`](https://github.com/NixOS/nixpkgs/commit/06b004173066220f65835a824f2fcff009dea066) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06b004173066220f65835a824f2fcff009dea066..pull/561545/head))
Merge: [`14b89024694d2a3fd08d49ed38a1452f44299d9d`](https://github.com/NixOS/nixpkgs/commit/14b89024694d2a3fd08d49ed38a1452f44299d9d)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/34336753970/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/asd6sz60j0nnr0dsb9kdabs3i25djkaq-bbedit-16.0.3
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bbedit

---
Tested binary from there in macOS 27 Golden Gate:
https://github.com/user-attachments/assets/c335fc63-17a1-4548-9c05-6618dc909845
