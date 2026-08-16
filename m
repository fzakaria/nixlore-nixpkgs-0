From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: support darwin
Date: Sun, 16 Aug 2026 10:04:15 +0000
Message-ID: <553228.c5306877981@nixpkgs.nixlore.dev>
In-Reply-To: <553228@nixpkgs.nixlore.dev>
References: <553228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553228#issuecomment-5306877981
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 553228`
Commit: [`865303bddabfca280cf75105f49bbebf99749468`](https://github.com/NixOS/nixpkgs/commit/865303bddabfca280cf75105f49bbebf99749468) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/865303bddabfca280cf75105f49bbebf99749468..pull/553228/head))
Merge: [`b66ed94b515a69aef056b4ee52188b3b2a8bc08e`](https://github.com/NixOS/nixpkgs/commit/b66ed94b515a69aef056b4ee52188b3b2a8bc08e)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/31940423330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/pnqdz3qf8fqvkm4xhkcbn407p5wq55fa-folia-major-0.6.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/jmivr42grj1iwhcb3wnprbn8sq3xhr0r-folia-major-0.6.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/8i6ch8z5g484w66l26k9aix5hbx48gvk-folia-major-0.6.15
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
