From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuios: 0.10.0 -> 0.10.1
Date: Mon, 19 Oct 2026 09:53:00 +0000
Message-ID: <575836.c6264482897@nixpkgs.nixlore.dev>
In-Reply-To: <575836@nixpkgs.nixlore.dev>
References: <575836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575836#issuecomment-6264482897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575836`
Commit: [`2650128e235f3fd160adfc706f27c9ebea5df7c9`](https://github.com/NixOS/nixpkgs/commit/2650128e235f3fd160adfc706f27c9ebea5df7c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2650128e235f3fd160adfc706f27c9ebea5df7c9..pull/575836/head))
Merge: [`92339e3f67fc41d6a4c0f51f8a84898eafe806a6`](https://github.com/NixOS/nixpkgs/commit/92339e3f67fc41d6a4c0f51f8a84898eafe806a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39232387928/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/shh3ph20z0v6dzyh83l7h5y1giflxnq7-tuios-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y60gq6816alf7qxvdbk9xzj3i43qicna-tuios-0.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tuios

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tuios

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tuios
