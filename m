From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.govee-local-api: 2.4.0 -> 3.1.0
Date: Fri, 23 Oct 2026 12:04:38 +0000
Message-ID: <552410.c6364453107@nixpkgs.nixlore.dev>
In-Reply-To: <552410@nixpkgs.nixlore.dev>
References: <552410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552410#issuecomment-6364453107
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552410`
Commit: [`56fab84805d67ca7c351f642af0b1958489f3561`](https://github.com/NixOS/nixpkgs/commit/56fab84805d67ca7c351f642af0b1958489f3561) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56fab84805d67ca7c351f642af0b1958489f3561..pull/552410/head))
Merge: [`dd920c0a18871cefacde5eae497a4d81e5dac894`](https://github.com/NixOS/nixpkgs/commit/dd920c0a18871cefacde5eae497a4d81e5dac894)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39949432173/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ch4g8yjv5fzk0nay0wyvjp6h4m666y9-python3.13-govee-local-api-3.1.0 \
  /nix/store/90d3hkndymk40xikgshjmxlqkgp4wc3z-homeassistant-test-govee_light_local-2026.10.2 \
  /nix/store/bcyhls8fl8yha7wvlkizj4rcj7j9gxc1-python3.14-govee-local-api-3.1.0-dist \
  /nix/store/ypzqhv290g4aisb6cmsis0bs49y55vcs-python3.14-govee-local-api-3.1.0 \
  /nix/store/vj5kgvk0q564v4dy2gphmjs70clmywyc-python3.13-govee-local-api-3.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3jcsyv6xk7l7nmd5bh5wxk6yvxcwy6m4-homeassistant-test-govee_light_local-2026.10.2 \
  /nix/store/gpbiwyl499ppi63i8s77ylcwx4ri209b-python3.14-govee-local-api-3.1.0-dist \
  /nix/store/dzdwlbc4szxsrqlv550wmnxrx3kpa5mn-python3.13-govee-local-api-3.1.0-dist \
  /nix/store/vmv69qh0fd63vkw915bngcx1igb0a14g-python3.13-govee-local-api-3.1.0 \
  /nix/store/06pvqwdl4qif0vkawszmjlkqn8m4q6xf-python3.14-govee-local-api-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.govee-local-api
- python313Packages.govee-local-api
- tests.home-assistant-components.govee_light_local

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.govee-local-api
- python314Packages.govee-local-api
- tests.home-assistant-components.govee_light_local

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.govee-local-api
- python314Packages.govee-local-api
