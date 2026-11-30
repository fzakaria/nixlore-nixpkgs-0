From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] files-cli: 2.15.463 -> 2.15.666
Date: Mon, 30 Nov 2026 23:09:58 +0000
Message-ID: <595589.c7294789787@nixpkgs.nixlore.dev>
In-Reply-To: <595589@nixpkgs.nixlore.dev>
References: <595589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595589#issuecomment-7294789787
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130230958.KX_W6fua5JB5-IIgvgnA6qkpn7Hj9VegKCBht8rPtYg@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595589`
Commit: [`038d607ca07d6df7fe7d8ac163215f10506ee24b`](https://github.com/NixOS/nixpkgs/commit/038d607ca07d6df7fe7d8ac163215f10506ee24b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/038d607ca07d6df7fe7d8ac163215f10506ee24b..pull/595589/head))
Merge: [`a520833bb838840e7df8d27cda3ecd7692993153`](https://github.com/NixOS/nixpkgs/commit/a520833bb838840e7df8d27cda3ecd7692993153)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46529026330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/76y7a5414ys1d0470dqjdxnqjbahyixq-files-cli-2.15.650
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gzy0s31sp47fh5kzc7ap12lxz42kl3cv-files-cli-2.15.650
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- files-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- files-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- files-cli
