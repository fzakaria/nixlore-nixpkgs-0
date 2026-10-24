From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu_scripts: 0-unstable-2026-10-02 -> 0-unstable-2026-10-23
Date: Sat, 24 Oct 2026 23:38:56 +0000
Message-ID: <578002.c6390972676@nixpkgs.nixlore.dev>
In-Reply-To: <578002@nixpkgs.nixlore.dev>
References: <578002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578002#issuecomment-6390972676
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578002`
Commit: [`85cff5d0d74d768c5e37536656eec662bcd2bb7a`](https://github.com/NixOS/nixpkgs/commit/85cff5d0d74d768c5e37536656eec662bcd2bb7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85cff5d0d74d768c5e37536656eec662bcd2bb7a..pull/578002/head))
Merge: [`cb8139e74ef5f38e0803a27dd315ba9ce1c51afe`](https://github.com/NixOS/nixpkgs/commit/cb8139e74ef5f38e0803a27dd315ba9ce1c51afe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40143382946/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ki1df6xqzaz6gbq2lb920yg96fqfk8pv-nu_scripts-0-unstable-2026-10-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7gsw1lm405mdd5apm2hr0ygqp1iycx9i-nu_scripts-0-unstable-2026-10-23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pzyw15sfs22kyxcz14xakrqf6lc2ih2j-nu_scripts-0-unstable-2026-10-23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nu_scripts

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nu_scripts

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nu_scripts
