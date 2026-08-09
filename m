From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.5.0 -> 6.5.1
Date: Sun, 09 Aug 2026 04:51:50 +0000
Message-ID: <550690.c5229832612@nixpkgs.nixlore.dev>
In-Reply-To: <550690@nixpkgs.nixlore.dev>
References: <550690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550690#issuecomment-5229832612
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550690`
Commit: [`8afda7e337c90719a93e1eb440bdda5b81f8570d`](https://github.com/NixOS/nixpkgs/commit/8afda7e337c90719a93e1eb440bdda5b81f8570d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8afda7e337c90719a93e1eb440bdda5b81f8570d..pull/550690/head))
Merge: [`aeb43124acc638f4ea03cfd80a64bde0781c5127`](https://github.com/NixOS/nixpkgs/commit/aeb43124acc638f4ea03cfd80a64bde0781c5127)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31294973641/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y35a0zkhh4zvki9ck5bn9cjqw58g94wd-armitage-1.0-unstable-2022-12-05 \
  /nix/store/xwn3pm0n4b552qnp994g9vsm7kvwyrn1-social-engineer-toolkit-8.0.3 \
  /nix/store/sk67d9j49fbjmh8x8i3gddb8b43swzn5-msfpc-1.4.5 \
  /nix/store/a0111r24n18vypkf63z06s8vxzmcysri-metasploit-framework-6.5.1 \
  /nix/store/4v8mrsvn28vwrqacysmfpsh4s5zcnnvx-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qnqla02bni8rinrlfxxprmbg9g9d7nhq-social-engineer-toolkit-8.0.3 \
  /nix/store/vpg1j42kx5zz32qba35zri5kmjqg7jnl-config-nix-unit \
  /nix/store/c9h55d3np4kpcnv9k8wa8zi3bkvpba85-armitage-1.0-unstable-2022-12-05 \
  /nix/store/jmyc4sakl8zsz5flvshl7dc58lra24fp-msfpc-1.4.5 \
  /nix/store/pzm1ak2dvn3vfv43qz37daqc8f5h0knl-metasploit-framework-6.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xrp775qbsdcbp65985pyd7xs0kg1zr8l-metasploit-framework-6.5.1 \
  /nix/store/h348pdha71pbg9b3rsykgh0nwhk6y0vy-armitage-1.0-unstable-2022-12-05 \
  /nix/store/v3k49isb87gm3hvfgs2by4aw5imsm427-msfpc-1.4.5 \
  /nix/store/kygrims1kgxxjj8a8jlfd8wsqlf5v617-config-nix-unit \
  /nix/store/z89lacrw9lglkbw8f8aczdafvls9i244-social-engineer-toolkit-8.0.3
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 5 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit
- tests.config-nix-unit
