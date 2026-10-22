From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.govee-ble: 1.4.0 -> 1.5.2
Date: Thu, 22 Oct 2026 01:17:40 +0000
Message-ID: <566963.c6330316045@nixpkgs.nixlore.dev>
In-Reply-To: <566963@nixpkgs.nixlore.dev>
References: <566963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566963#issuecomment-6330316045
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566963`
Commit: [`0a990485dd9ff676841f3c3569a2c677f96fc61a`](https://github.com/NixOS/nixpkgs/commit/0a990485dd9ff676841f3c3569a2c677f96fc61a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a990485dd9ff676841f3c3569a2c677f96fc61a..pull/566963/head))
Merge: [`5d301243d268cd62234c0f19ef49de14bb14599c`](https://github.com/NixOS/nixpkgs/commit/5d301243d268cd62234c0f19ef49de14bb14599c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39704509614/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/981gpgpm0c3drlmckh6c41n0cjxjwinj-python3.14-govee-ble-1.5.1 \
  /nix/store/hp6mdjvydh3bk32v3kpzi8hszwiajyzw-python3.13-govee-ble-1.5.1-dist \
  /nix/store/nlh3haa69j818i4faapc7li0k0qm0p0y-python3.13-govee-ble-1.5.1 \
  /nix/store/q1363b6r3ik5qb5dzn59dhwd6ahnb7bx-python3.14-govee-ble-1.5.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v122986lw210rzfqb25f4479w68a6bpa-python3.14-govee-ble-1.5.1 \
  /nix/store/s9ghwg6mxbb9dci06rwzc04lg91q4d16-python3.14-govee-ble-1.5.1-dist \
  /nix/store/4wa35hcq1fhw5kcxj16zwxxr2bm34gdx-python3.13-govee-ble-1.5.1 \
  /nix/store/z5d4m90ssq5h0qjx268ilbdgn2hbh367-python3.13-govee-ble-1.5.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.govee_ble

  :white_check_mark: 2 packages built:

- python314Packages.govee-ble
- python313Packages.govee-ble

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.govee_ble

  :white_check_mark: 2 packages built:

- python314Packages.govee-ble
- python313Packages.govee-ble

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
