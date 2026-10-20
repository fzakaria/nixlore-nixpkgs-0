From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uplift: init at 2.26.0
Date: Tue, 20 Oct 2026 22:26:33 +0000
Message-ID: <431097.c6303161290@nixpkgs.nixlore.dev>
In-Reply-To: <431097@nixpkgs.nixlore.dev>
References: <431097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431097#issuecomment-6303161290
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 431097`
Commit: [`51b9e2f4b1e9280df9580fe59b17decf3f1243fa`](https://github.com/NixOS/nixpkgs/commit/51b9e2f4b1e9280df9580fe59b17decf3f1243fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51b9e2f4b1e9280df9580fe59b17decf3f1243fa..pull/431097/head))
Merge: [`66ba40dc49b026f92017ef938f7da90c58f38679`](https://github.com/NixOS/nixpkgs/commit/66ba40dc49b026f92017ef938f7da90c58f38679)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39477817910/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g8zy0wqxqiiy1p5q2b3d48rb541khvj5-uplift-2.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wa93h1dza983izclm7ddihyr0q4kxqr1-uplift-2.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/skqzqjry4sw1ns927j89cmyvpz9fzjyq-uplift-2.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uplift

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uplift

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uplift
