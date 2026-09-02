From: "abezukor" <abezukor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kache: init at 0.13.0
Date: Wed, 02 Sep 2026 19:59:44 +0000
Message-ID: <549316.c5515589794@nixpkgs.nixlore.dev>
In-Reply-To: <549316@nixpkgs.nixlore.dev>
References: <549316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549316#issuecomment-5515589794
X-GitHub-Login: abezukor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549316`
Commit: `75103fed80be328a9cf488aab958a1d5014842f2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kache

---

It seems you did not update the source hash
```
nix run "github:NixOS/nixpkgs/pull/549316/head#kache"
error: hash mismatch in fixed-output derivation '/nix/store/0qwpd0a2blcbcc31hv4mzaibrf9r9v58-source.drv':
         specified: sha256-foSH+N/EhZFbEPD1yFbZDzxv+B2Q7IVEJA0Q4BPsRVQ=
            got:    sha256-E+1oHJ3sTVh3gJbOhHesXNo65ksl5sCoQY54NTpQWx0=
error: Cannot build '/nix/store/0c0g2d4ryvbg903ilkvq7aqbrmy6afmz-kache-0.15.1-vendor-staging.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7b3d02av36h2ii9sh50v9ic56r086fbi-kache-0.15.1-vendor-staging
error: Cannot build '/nix/store/lfmiwvbm9m8g1grf1r5x75ljpkfxdlsv-kache-0.15.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ybcbf1x709zpqr4vimjipnbxbbsw3p54-kache-0.15.1
error: Build failed due to failed dependency

```
