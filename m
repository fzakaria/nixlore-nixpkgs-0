From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soloist: init at 1.3.9
Date: Thu, 15 Oct 2026 17:59:43 +0000
Message-ID: <565860.c6198783368@nixpkgs.nixlore.dev>
In-Reply-To: <565860@nixpkgs.nixlore.dev>
References: <565860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565860#issuecomment-6198783368
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 565860`
Commit: [`ba6cfd01a05bbc3e5467d6011b639ace16ae02bd`](https://github.com/NixOS/nixpkgs/commit/ba6cfd01a05bbc3e5467d6011b639ace16ae02bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba6cfd01a05bbc3e5467d6011b639ace16ae02bd..pull/565860/head))
Merge: [`fe1ab3802ff9b6bf834c270f31dae440be70a36e`](https://github.com/NixOS/nixpkgs/commit/fe1ab3802ff9b6bf834c270f31dae440be70a36e)

Triggered by @tlvince (323761)
Logs: https://github.com/tlvince/nixpkgs-review-gha/actions/runs/37630032727/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/alkc14dyzrw2fy8nnd661fp4avy9vnwh-soloist-1.3.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/51bwnh3fn2aa3nz0691ffd96lcqqy4g3-soloist-1.3.9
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
