From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: 1.30.0 -> 1.31.0
Date: Fri, 27 Nov 2026 03:58:12 +0000
Message-ID: <593920.c7209413877@nixpkgs.nixlore.dev>
In-Reply-To: <593920@nixpkgs.nixlore.dev>
References: <593920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593920#issuecomment-7209413877
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593920`
Commit: [`237b6244328dd6faf64e6c147c688a0d75e25ecc`](https://github.com/NixOS/nixpkgs/commit/237b6244328dd6faf64e6c147c688a0d75e25ecc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/237b6244328dd6faf64e6c147c688a0d75e25ecc..pull/593920/head))
Merge: [`5ed0745c8e353ce28cb37a0afaf7e9f00c5ab81f`](https://github.com/NixOS/nixpkgs/commit/5ed0745c8e353ce28cb37a0afaf7e9f00c5ab81f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45936431919/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l99xwjhi4r169nw7r0hnwraylr1bdw0y-bazelisk-1.31.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pw90a29cb0ad4gb32fp4mx2k5zdkvi7j-bazelisk-1.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lcwrdbksf8yw35vgwgwh5i3ivajh475g-bazelisk-1.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bazelisk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bazelisk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bazelisk
