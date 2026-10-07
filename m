From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soloist: init at 1.3.9
Date: Wed, 07 Oct 2026 14:12:44 +0000
Message-ID: <565860.c6039811561@nixpkgs.nixlore.dev>
In-Reply-To: <565860@nixpkgs.nixlore.dev>
References: <565860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565860#issuecomment-6039811561
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 565860`
Commit: [`c3e5f7e20e3bc7e3db2ed7e1de0b582911a5de26`](https://github.com/NixOS/nixpkgs/commit/c3e5f7e20e3bc7e3db2ed7e1de0b582911a5de26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3e5f7e20e3bc7e3db2ed7e1de0b582911a5de26..pull/565860/head))
Merge: [`6758a39cc199d9c73a461ccb09b011b09c1aef8c`](https://github.com/NixOS/nixpkgs/commit/6758a39cc199d9c73a461ccb09b011b09c1aef8c)

Triggered by @tlvince (323761)
Logs: https://github.com/tlvince/nixpkgs-review-gha/actions/runs/37630032727/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/4l4xr20milyiydpc2xayla8n3n5vxq7p-soloist-1.3.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/p43rxyj5zfh6icfxs3ipnp2n4x65pcby-soloist-1.3.8
```
---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- soloist

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- soloist
