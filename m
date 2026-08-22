From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettbox: init at 1.20.3
Date: Sat, 22 Aug 2026 08:33:44 +0000
Message-ID: <555131.c5379337591@nixpkgs.nixlore.dev>
In-Reply-To: <555131@nixpkgs.nixlore.dev>
References: <555131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555131#issuecomment-5379337591
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 555131`
Commit: [`af56c68efe4a214bf45c14f851143834e6c97e11`](https://github.com/NixOS/nixpkgs/commit/af56c68efe4a214bf45c14f851143834e6c97e11) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af56c68efe4a214bf45c14f851143834e6c97e11..pull/555131/head))
Merge: [`acf8ddb65589d40c339f6a6cc8958f739465769a`](https://github.com/NixOS/nixpkgs/commit/acf8ddb65589d40c339f6a6cc8958f739465769a)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/32562113399/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/fmwfklhq5f43zgzw12l65a8zqkf0xd75-bettbox-1.18.10 \
  /nix/store/sql3jav8cbxgisqcqhhdhp4b5p3dz6sw-bettbox-1.18.10-debug \
  /nix/store/bwq5bc5cxvd6nd4r99c8v4cx0dcqla6k-bettbox-1.18.10-pubcache
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/63rwfb387gjnk0l7np3097xrxp9v192y-bettbox-1.18.10 \
  /nix/store/lczz52jyzpqfsqhs7ifv26hsh96rlbxx-bettbox-1.18.10-debug \
  /nix/store/gxas57z7rxhpf0plzi4jshkwbk4h27ir-bettbox-1.18.10-pubcache
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- bettbox

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- bettbox
