From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lug-helper: 4.14 -> 4.17
Date: Fri, 23 Oct 2026 13:28:09 +0000
Message-ID: <549699.c6365997294@nixpkgs.nixlore.dev>
In-Reply-To: <549699@nixpkgs.nixlore.dev>
References: <549699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549699#issuecomment-6365997294
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 549699`
Commit: [`fa86da4a8c2e01c8c7dfcaba7100dbf2a729941b`](https://github.com/NixOS/nixpkgs/commit/fa86da4a8c2e01c8c7dfcaba7100dbf2a729941b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa86da4a8c2e01c8c7dfcaba7100dbf2a729941b..pull/549699/head))
Merge: [`2d2a7dce6b1910bbacf8fff58ea319ed5358fadd`](https://github.com/NixOS/nixpkgs/commit/2d2a7dce6b1910bbacf8fff58ea319ed5358fadd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39960550735/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rx3jfzll1fw751p1m72imb5c63rrfz01-lug-helper-4.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8i40sidvarqszab8rh8r2ghmh8cla62p-lug-helper-4.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lug-helper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lug-helper

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
