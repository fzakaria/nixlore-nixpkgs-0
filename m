From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.6.2 -> 0.6.4
Date: Sun, 09 Aug 2026 05:32:29 +0000
Message-ID: <550698.c5229966516@nixpkgs.nixlore.dev>
In-Reply-To: <550698@nixpkgs.nixlore.dev>
References: <550698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550698#issuecomment-5229966516
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550698`
Commit: [`022ae07d6014d4eeaac70bb7528d5353e5731f2c`](https://github.com/NixOS/nixpkgs/commit/022ae07d6014d4eeaac70bb7528d5353e5731f2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/022ae07d6014d4eeaac70bb7528d5353e5731f2c..pull/550698/head))
Merge: [`37fa6ef405e7721e56d92eb1ae4b3be57edb3f06`](https://github.com/NixOS/nixpkgs/commit/37fa6ef405e7721e56d92eb1ae4b3be57edb3f06)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31296651193/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jni369afi6f23abk4w8bmswisr70kjxy-sc-controller-0.6.4-dist \
  /nix/store/k0cjbfjavfdyqw9v9zkap07wmqyax3sh-sc-controller-0.6.4 \
  /nix/store/jiziz088gd29vjv0si2grp7l9by8bdf0-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9pazmvnmxkx9j3sxmyqs0q6qs6qjlndc-config-nix-unit \
  /nix/store/ds51gx142y7qc962zp04ycww3lh13zbn-sc-controller-0.6.4 \
  /nix/store/01ciy6l0gbvp3xh5cf6ybpyk72ay6imk-sc-controller-0.6.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/z8z6r4icjwq3az6g4gg7fdhd6ssgw64b-config-nix-unit
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- sc-controller
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- sc-controller
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- tests.config-nix-unit
