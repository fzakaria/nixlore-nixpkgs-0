From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: 25.2.15 -> 25.2.44
Date: Fri, 27 Nov 2026 04:27:07 +0000
Message-ID: <593810.c7209808807@nixpkgs.nixlore.dev>
In-Reply-To: <593810@nixpkgs.nixlore.dev>
References: <593810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593810#issuecomment-7209808807
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593810`
Commit: [`8262634506d95f3fc01c95d02e3c51b0d8d2a77f`](https://github.com/NixOS/nixpkgs/commit/8262634506d95f3fc01c95d02e3c51b0d8d2a77f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8262634506d95f3fc01c95d02e3c51b0d8d2a77f..pull/593810/head))
Merge: [`2dce71994c02abecc68bb7f87fb535ebf9444a5c`](https://github.com/NixOS/nixpkgs/commit/2dce71994c02abecc68bb7f87fb535ebf9444a5c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45939094511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v1kam5w4wdk5r4xkd3wkd70qaymcvcr4-balena-cli-25.2.44
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mzagqzlb9p7pgrh8wwaf9v1hi7qm4618-balena-cli-25.2.44
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5hh4wniflsfi960adqkcbgpz65b35xp5-balena-cli-25.2.44
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- balena-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- balena-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- balena-cli
