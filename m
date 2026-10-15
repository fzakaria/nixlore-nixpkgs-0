From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2
Date: Thu, 15 Oct 2026 01:20:35 +0000
Message-ID: <573473.c6182177726@nixpkgs.nixlore.dev>
In-Reply-To: <573473@nixpkgs.nixlore.dev>
References: <573473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573473#issuecomment-6182177726
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d69295d`](https://github.com/Defelo/nixpkgs-review-gha/commit/d69295de7f1cc8031fdd7c2e150f951a9ab37aba))

Command: `nixpkgs-review pr 573473`
Commit: [`8bb7bd77f523d04b2138017faeeb3d62f527462c`](https://github.com/NixOS/nixpkgs/commit/8bb7bd77f523d04b2138017faeeb3d62f527462c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bb7bd77f523d04b2138017faeeb3d62f527462c..pull/573473/head))
Merge: [`6e58f6cd87090bc9ba7bfa6e705b4dc32d1b65f1`](https://github.com/NixOS/nixpkgs/commit/6e58f6cd87090bc9ba7bfa6e705b4dc32d1b65f1)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/38664738212/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/2dapfkja1izih507jalpysgp092d7qzw-charles-5.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/hfa0iyxwzmxl02pgf6xbqfwcp6aalryi-charles-5.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/bp76mba7d1z3krw1sp13zmjd7r51iybn-charles-5.2.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- charles (charles5)

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- charles (charles5)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- charles (charles5)
