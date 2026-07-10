From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.swift: 2.37.1 -> 2.38.1
Date: Fri, 10 Jul 2026 15:16:37 +0000
Message-ID: <540392.c4936778720@nixpkgs.nixlore.dev>
In-Reply-To: <540392@nixpkgs.nixlore.dev>
References: <540392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540392#issuecomment-4936778720
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540392`
Commit: [`4da8a5856dad8ca872dfc98cd9b817051410b8b9`](https://github.com/NixOS/nixpkgs/commit/4da8a5856dad8ca872dfc98cd9b817051410b8b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4da8a5856dad8ca872dfc98cd9b817051410b8b9..pull/540392/head))
Merge: [`39460a3664a4aa71abd20a2c29d773e0425553c8`](https://github.com/NixOS/nixpkgs/commit/39460a3664a4aa71abd20a2c29d773e0425553c8)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29102782711/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hc1622qkvymdxa0fjjpg8qyc8r9sb7c5-python3.14-swift-2.38.0 \
  /nix/store/bnm215fgqdziwjzfjw7pggh24j7fr4x5-python3.13-swift-2.38.0-dist \
  /nix/store/1anq8slx4ycj3r927dwvq2kv8hqgi81z-python3.14-swift-2.38.0-dist \
  /nix/store/016n0dk3r4s1vbkm8p9360kb6kgk0msz-python3.13-swift-2.38.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pfkf9ah61lialmx4q6rsxnxi3pm0xn7a-python3.13-swift-2.38.0-dist \
  /nix/store/32sxrcliyxckq53iql48yq9mpv6k9c5y-python3.14-swift-2.38.0 \
  /nix/store/4q26phnj337ngf6fdpq76csxbdsnzw20-python3.13-swift-2.38.0 \
  /nix/store/6dpph78m4zy9ghjv1izk7sjw7yb7d38l-python3.14-swift-2.38.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.swift
- python314Packages.swift

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.swift
- python314Packages.swift

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages still failing to build (also failed on master):

- python313Packages.swift
- python314Packages.swift
