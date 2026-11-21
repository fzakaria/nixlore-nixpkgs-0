From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-tui: 0.7.5 -> 0.7.6
Date: Sat, 21 Nov 2026 23:09:56 +0000
Message-ID: <591400.c7070688547@nixpkgs.nixlore.dev>
In-Reply-To: <591400@nixpkgs.nixlore.dev>
References: <591400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591400#issuecomment-7070688547
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591400`
Commit: [`bc6a620ac1fb6808a1b2b9e18f3344252940caf6`](https://github.com/NixOS/nixpkgs/commit/bc6a620ac1fb6808a1b2b9e18f3344252940caf6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc6a620ac1fb6808a1b2b9e18f3344252940caf6..pull/591400/head))
Merge: [`c73d36a5190f1a3c9a579c20196b61388303af91`](https://github.com/NixOS/nixpkgs/commit/c73d36a5190f1a3c9a579c20196b61388303af91)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954063636/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ic7bw5n15nchnc2lm6b5inrxbd5c4sg-otel-tui-0.7.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dfnkdgwpra0dqpwrs75627zdm1rw5mnj-otel-tui-0.7.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zyqzhyc6drgzfnq415v49j5mgj6nhcwi-otel-tui-0.7.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- otel-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- otel-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- otel-tui
