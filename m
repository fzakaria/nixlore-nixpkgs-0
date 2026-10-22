From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbreakouthd: 1.2.3 -> 1.2.4
Date: Thu, 22 Oct 2026 18:21:28 +0000
Message-ID: <562655.c6348062228@nixpkgs.nixlore.dev>
In-Reply-To: <562655@nixpkgs.nixlore.dev>
References: <562655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562655#issuecomment-6348062228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562655`
Commit: [`64ae4b8b3e4b029b76977dc3319b4d2bda2ed035`](https://github.com/NixOS/nixpkgs/commit/64ae4b8b3e4b029b76977dc3319b4d2bda2ed035) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64ae4b8b3e4b029b76977dc3319b4d2bda2ed035..pull/562655/head))
Merge: [`d5667249f79711c2f56cd2c4a1a6115cb04cdd74`](https://github.com/NixOS/nixpkgs/commit/d5667249f79711c2f56cd2c4a1a6115cb04cdd74)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39829918892/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lnfrxr48prjf8mw2ii7cvn4lnasgl59p-lbreakouthd-1.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kqj84xb4864kmkkndmf2rg5rc8cbxsgx-lbreakouthd-1.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d77dqyx6g54qqagpgcqzb9ncjvvirhwl-lbreakouthd-1.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lbreakouthd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lbreakouthd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lbreakouthd
