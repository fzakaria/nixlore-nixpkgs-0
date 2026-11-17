From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: 0.2.2-rc.1 -> 0.2.2-rc.3
Date: Tue, 17 Nov 2026 14:44:39 +0000
Message-ID: <589494.c6951346063@nixpkgs.nixlore.dev>
In-Reply-To: <589494@nixpkgs.nixlore.dev>
References: <589494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589494#issuecomment-6951346063
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 589494`
Commit: [`9a8122e3150702d1f09eff75f0bb6efc959212ff`](https://github.com/NixOS/nixpkgs/commit/9a8122e3150702d1f09eff75f0bb6efc959212ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a8122e3150702d1f09eff75f0bb6efc959212ff..pull/589494/head))
Merge: [`ae4fd5eb0375bf217dde0063b19e8ce4ec1f2d8e`](https://github.com/NixOS/nixpkgs/commit/ae4fd5eb0375bf217dde0063b19e8ce4ec1f2d8e)

Triggered by @tlvince (323761)
Logs: https://github.com/tlvince/nixpkgs-review-gha/actions/runs/44104130971/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/yj3kg8bl0g3jb6v932vpzrmhmv813z6b-deepseek-harness-0.2.2-rc.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/2d4jjb1dhdhshz8g1hb330spjwx6yi4g-deepseek-harness-0.2.2-rc.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- deepseek-harness

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- deepseek-harness
