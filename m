From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: 0.7.3 -> 0.7.4
Date: Mon, 07 Sep 2026 04:43:46 +0000
Message-ID: <560764.c5565149914@nixpkgs.nixlore.dev>
In-Reply-To: <560764@nixpkgs.nixlore.dev>
References: <560764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560764#issuecomment-5565149914
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 560764`
Commit: [`6f4c18c3575f54a511c7cb3bab69d8cfc601eb23`](https://github.com/NixOS/nixpkgs/commit/6f4c18c3575f54a511c7cb3bab69d8cfc601eb23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f4c18c3575f54a511c7cb3bab69d8cfc601eb23..pull/560764/head))
Merge: [`53adc69196a356e327a69c7753336acddcdcae18`](https://github.com/NixOS/nixpkgs/commit/53adc69196a356e327a69c7753336acddcdcae18)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/34083899850/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/xrcbbiiflw563x86j8d57ba6nqkpby89-folia-major-0.7.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/8hlrqba6gx5yr9lw71w38vpjyjig7cqy-folia-major-0.7.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/y3v1hiqyl4f1hhw18lyn4f5fy18hnrgh-folia-major-0.7.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- folia-major

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- folia-major

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- folia-major
