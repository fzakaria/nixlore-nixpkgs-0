From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govc: 0.55.1 -> 0.56.2
Date: Fri, 23 Oct 2026 07:52:45 +0000
Message-ID: <554968.c6360202125@nixpkgs.nixlore.dev>
In-Reply-To: <554968@nixpkgs.nixlore.dev>
References: <554968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554968#issuecomment-6360202125
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554968`
Commit: [`1f5dffd0b19f8da3c345175b0fdb09bc09e1ff25`](https://github.com/NixOS/nixpkgs/commit/1f5dffd0b19f8da3c345175b0fdb09bc09e1ff25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f5dffd0b19f8da3c345175b0fdb09bc09e1ff25..pull/554968/head))
Merge: [`b6cf84250110db3efddaec8f416cda90b74b1600`](https://github.com/NixOS/nixpkgs/commit/b6cf84250110db3efddaec8f416cda90b74b1600)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39920082528/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ghcmlfbw9m9041nfdqb0b884di4lrpif-govc-0.56.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i0yjyzwcdjk9bf7w2wma8w5w3rr8g432-govc-0.56.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/689ikivmw8byqjlhjmg1zms9v9p5vsg0-govc-0.56.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- govc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- govc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- govc
