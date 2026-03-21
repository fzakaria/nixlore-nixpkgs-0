From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archey4: init at 4.15.0.0
Date: Sat, 21 Mar 2026 01:41:32 +0000
Message-ID: <501813.c4101788547@nixpkgs.nixlore.dev>
In-Reply-To: <501813@nixpkgs.nixlore.dev>
References: <501813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501813#issuecomment-4101788547
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501813`
Commit: [`0cb93f1e01bf0dda9cbd96c173512af22aa43ebd`](https://github.com/NixOS/nixpkgs/commit/0cb93f1e01bf0dda9cbd96c173512af22aa43ebd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0cb93f1e01bf0dda9cbd96c173512af22aa43ebd..pull/501813/head))
Merge: [`339b005c79c9f725f53e0d4b41054ef590adc10b`](https://github.com/NixOS/nixpkgs/commit/339b005c79c9f725f53e0d4b41054ef590adc10b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23369202205

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501813-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yy6j596cqxkzyhzpsiz6nnyafvpjkdwq-archey4-4.15.0.0 \
  /nix/store/b880ak231mk1c0qay7k2r7szkzfr9638-archey4-4.15.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501813-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7va5718ca0154h9jilbkfxm0qi7kwy70-archey4-4.15.0.0 \
  /nix/store/09drgwcyq121qn0vl3l6jqwh2xp7l3l5-archey4-4.15.0.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501813-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4f0zpwiyvb8bqk5nzffi287hxk82xgwk-archey4-4.15.0.0 \
  /nix/store/kqcr0rrla5f2x8cqibyk7s2pzls8f5zc-archey4-4.15.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501813-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ifmrhwbxi140b1h2jyqngs712rn3r42-archey4-4.15.0.0 \
  /nix/store/y9v22qj2xzsi5p4847y0i6li61baf4w7-archey4-4.15.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- archey4
- archey4.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- archey4
- archey4.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- archey4
- archey4.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- archey4
- archey4.dist
