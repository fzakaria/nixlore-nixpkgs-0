From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tideways-daemon: 1.19.2 -> 1.19.4
Date: Fri, 27 Nov 2026 22:17:26 +0000
Message-ID: <594353.c7229197961@nixpkgs.nixlore.dev>
In-Reply-To: <594353@nixpkgs.nixlore.dev>
References: <594353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594353#issuecomment-7229197961
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594353`
Commit: [`1db6d97439cf048be1112851ead651e9e5f23969`](https://github.com/NixOS/nixpkgs/commit/1db6d97439cf048be1112851ead651e9e5f23969) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1db6d97439cf048be1112851ead651e9e5f23969..pull/594353/head))
Merge: [`513ab22c3ef91ff79af96ae6f029cfa0c6e6a45b`](https://github.com/NixOS/nixpkgs/commit/513ab22c3ef91ff79af96ae6f029cfa0c6e6a45b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075220148/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lg60qysf1n5q54dcy28962ccq22ka430-tideways-daemon-1.19.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4bfigpg4riizny42ckizigkkbcn45bhd-tideways-daemon-1.19.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nxaycmfagb07k5n37y9ha5kivlvjxrdc-tideways-daemon-1.19.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tideways-daemon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tideways-daemon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tideways-daemon
