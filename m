From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piv-agent: 0.24.0 -> 2.0.0
Date: Sat, 31 Oct 2026 00:32:18 +0000
Message-ID: <534856.c6536547682@nixpkgs.nixlore.dev>
In-Reply-To: <534856@nixpkgs.nixlore.dev>
References: <534856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534856#issuecomment-6536547682
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 534856 --eval local`
Commit: [`45c9747b1475e1b5a8c8ba618e3286081d238486`](https://github.com/NixOS/nixpkgs/commit/45c9747b1475e1b5a8c8ba618e3286081d238486) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45c9747b1475e1b5a8c8ba618e3286081d238486..pull/534856/head))
Merge: [`674d4c83f8173a87734d2fd1909cb4f829683e04`](https://github.com/NixOS/nixpkgs/commit/674d4c83f8173a87734d2fd1909cb4f829683e04)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41146776954/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0kg2r7avx4x3yl2krkr2s9r2kgp6s21-piv-agent-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dkjjblcqclbq3dhnz1f494zw5v2jamf9-piv-agent-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ssnfpr0wspdzqrzqq3lp3kyysqcxaah-piv-agent-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- piv-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- piv-agent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- piv-agent
