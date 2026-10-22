From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocities: 0.0.20 -> 0.2.1
Date: Thu, 22 Oct 2026 22:45:08 +0000
Message-ID: <561514.c6352962547@nixpkgs.nixlore.dev>
In-Reply-To: <561514@nixpkgs.nixlore.dev>
References: <561514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561514#issuecomment-6352962547
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561514`
Commit: [`c2f5e3d8cd6a593bf66de305573d04dbb2a371bf`](https://github.com/NixOS/nixpkgs/commit/c2f5e3d8cd6a593bf66de305573d04dbb2a371bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2f5e3d8cd6a593bf66de305573d04dbb2a371bf..pull/561514/head))
Merge: [`4efbe593461fa423da26857c4fc3e1fbf1af0b00`](https://github.com/NixOS/nixpkgs/commit/4efbe593461fa423da26857c4fc3e1fbf1af0b00)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39861653946/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87jzdap8slrckxkz2hbs1gnvxkj5pq5s-neocities-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zdayzbyc98srk3lmnvlr7iq0d40v9k3g-neocities-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d8fg0w5hj87qmqx0hz5m7kj2l59m3gfi-neocities-0.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- neocities

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- neocities

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- neocities
