From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: 1.32.0 -> 2.1.0
Date: Tue, 25 Aug 2026 07:10:05 +0000
Message-ID: <552146.c5406802114@nixpkgs.nixlore.dev>
In-Reply-To: <552146@nixpkgs.nixlore.dev>
References: <552146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552146#issuecomment-5406802114
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552146`
Commit: [`8cf17dab12fe4adf0e28ddee971579739b83e165`](https://github.com/NixOS/nixpkgs/commit/8cf17dab12fe4adf0e28ddee971579739b83e165) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cf17dab12fe4adf0e28ddee971579739b83e165..pull/552146/head))
Merge: [`7ca6d2695fe5f89dce48ed37d5f9eccb27e809bb`](https://github.com/NixOS/nixpkgs/commit/7ca6d2695fe5f89dce48ed37d5f9eccb27e809bb)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/32815838975/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/fiph2i6mklqlk78bllphxlbjd4nhn23h-aube-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/b56jkgiq922gzrl6q9hfrpipn9ccjbxv-aube-2.1.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aube

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- aube

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- aube
