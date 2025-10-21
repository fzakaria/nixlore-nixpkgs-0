From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eget: remove unrelated binaries
Date: Tue, 21 Oct 2025 05:26:38 +0000
Message-ID: <454090.c3424733669@nixpkgs.nixlore.dev>
In-Reply-To: <454090@nixpkgs.nixlore.dev>
References: <454090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454090#issuecomment-3424733669
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454090`
Commit: [`78f91aa72e3bb7a4d43cb781d5797d79a5d81575`](https://github.com/NixOS/nixpkgs/commit/78f91aa72e3bb7a4d43cb781d5797d79a5d81575) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78f91aa72e3bb7a4d43cb781d5797d79a5d81575..pull/454090/head))
Merge: [`d78e50732f926dff025320d83e839759ec427ac5`](https://github.com/NixOS/nixpkgs/commit/d78e50732f926dff025320d83e839759ec427ac5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18673588685

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454090-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2s86wcb58d216gsvcvrf95zq06nkaw06-eget-1.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454090-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sdvi1krqmzp0vp4nmigrq3hx08qm96hd-eget-1.3.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454090-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zk1pby2wvwrlwan4ykz6db85jvhmvv6w-eget-1.3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454090-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6z0yddyvxbpd579yi34cdl6s920fw9hc-eget-1.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eget

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eget

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eget

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eget
