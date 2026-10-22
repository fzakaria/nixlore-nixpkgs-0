From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: 32 -> 33
Date: Thu, 22 Oct 2026 06:25:55 +0000
Message-ID: <572050.c6334287673@nixpkgs.nixlore.dev>
In-Reply-To: <572050@nixpkgs.nixlore.dev>
References: <572050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572050#issuecomment-6334287673
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572050`
Commit: [`073df8e99a63a5486041f94abd510130f7bc5ff3`](https://github.com/NixOS/nixpkgs/commit/073df8e99a63a5486041f94abd510130f7bc5ff3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/073df8e99a63a5486041f94abd510130f7bc5ff3..pull/572050/head))
Merge: [`ebc21ca87841c7f9af56454fb89fefc5dcbb5193`](https://github.com/NixOS/nixpkgs/commit/ebc21ca87841c7f9af56454fb89fefc5dcbb5193)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39499251864/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifhdjysx42zg3zmjf15hx26s43p57d1g-signify-33 \
  /nix/store/85pzhlyq9xckynn8wi118xj24fpfpdnr-got-0.129
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f6073zcswashp4m9zyiwnrk44nqiv2ck-got-0.129 \
  /nix/store/r5np243sbycwv352izmjyqa626l3im0k-signify-33
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- signify
- got

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- signify
- got

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
