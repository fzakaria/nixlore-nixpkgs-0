From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whirlpool-sixth-sense: 2.1.0 -> 2.1.1
Date: Tue, 20 Oct 2026 03:51:45 +0000
Message-ID: <575045.c6282951643@nixpkgs.nixlore.dev>
In-Reply-To: <575045@nixpkgs.nixlore.dev>
References: <575045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575045#issuecomment-6282951643
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575045`
Commit: [`3f7e19fccbab23f6f91ef5692a9bc5356b66bdac`](https://github.com/NixOS/nixpkgs/commit/3f7e19fccbab23f6f91ef5692a9bc5356b66bdac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f7e19fccbab23f6f91ef5692a9bc5356b66bdac..pull/575045/head))
Merge: [`23f27c686da724458797a7a9348d7075202a26de`](https://github.com/NixOS/nixpkgs/commit/23f27c686da724458797a7a9348d7075202a26de)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39365788836/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pmcpnbdnydc7li2aq3na31zv0v50aycq-python3.14-whirlpool-sixth-sense-2.1.1-dist \
  /nix/store/dpc6r0b1ml61gbzx57ils2kgmr45gl9w-python3.14-whirlpool-sixth-sense-2.1.1 \
  /nix/store/dj9s3kj1sbysks45dr6h9wra890xls5w-homeassistant-test-whirlpool-2026.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wpy8d5s70363xl64b526zd8dq7i8j8gp-python3.14-whirlpool-sixth-sense-2.1.1 \
  /nix/store/0sfjaxnwfczsb2sypk1aagn29rdxrhm0-homeassistant-test-whirlpool-2026.10.2 \
  /nix/store/fzhbi5a62hxdqprndc25fzm16rzb59bf-python3.14-whirlpool-sixth-sense-2.1.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.whirlpool-sixth-sense

  :white_check_mark: 2 packages built:

- python314Packages.whirlpool-sixth-sense
- tests.home-assistant-components.whirlpool

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.whirlpool-sixth-sense

  :white_check_mark: 2 packages built:

- python314Packages.whirlpool-sixth-sense
- tests.home-assistant-components.whirlpool

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.whirlpool-sixth-sense
- python314Packages.whirlpool-sixth-sense
