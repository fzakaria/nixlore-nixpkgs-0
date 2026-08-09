From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dashscope: 1.25.9 -> 1.26.6
Date: Sun, 09 Aug 2026 04:00:02 +0000
Message-ID: <550380.c5229669696@nixpkgs.nixlore.dev>
In-Reply-To: <550380@nixpkgs.nixlore.dev>
References: <550380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550380#issuecomment-5229669696
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550380`
Commit: [`c60b432fe7a678a39335669e5671374adb764dfc`](https://github.com/NixOS/nixpkgs/commit/c60b432fe7a678a39335669e5671374adb764dfc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c60b432fe7a678a39335669e5671374adb764dfc..pull/550380/head))
Merge: [`3ff21c4eb7f82d52dcec6c8ad69e7a4082b06db3`](https://github.com/NixOS/nixpkgs/commit/3ff21c4eb7f82d52dcec6c8ad69e7a4082b06db3)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31293339411/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j5iivwjpkx7fn4s1xp7izkz1ibf8j4va-python3.13-dashscope-1.26.6-dist \
  /nix/store/ifr7pj5mc8wndr2llx5g4ba84hyc3m60-python3.14-dashscope-1.26.6 \
  /nix/store/2dg8q455622b94ir7ksy0kd8c55r2zvb-python3.13-dashscope-1.26.6 \
  /nix/store/ai62wp3s6gf9wssd7lv8vkcaxlyf3am8-python3.14-dashscope-1.26.6-dist \
  /nix/store/v2578rrdj7maad5jacs0ydgdbhy7s4yx-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2b6l3sx703q78qj0mzrdl3r3417af5z8-python3.14-dashscope-1.26.6 \
  /nix/store/0xifp46dwzvrvk9fyhpqx81j64wz7815-config-nix-unit \
  /nix/store/f835iyzyp486qqyji06nj6knscki05ds-python3.13-dashscope-1.26.6 \
  /nix/store/mhl1953d1b6npjaf3qdq4frrc59z9h7h-python3.13-dashscope-1.26.6-dist \
  /nix/store/m8qm0glbaz643g20h4x9hf5hzi8ibnky-python3.14-dashscope-1.26.6-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.dashscope
- python314Packages.dashscope
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.dashscope
- python314Packages.dashscope
- tests.config-nix-unit
