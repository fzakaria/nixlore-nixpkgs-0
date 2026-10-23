From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.harlequin-postgres: 1.3.1 -> 1.6.0
Date: Fri, 23 Oct 2026 03:25:32 +0000
Message-ID: <559033.c6356636773@nixpkgs.nixlore.dev>
In-Reply-To: <559033@nixpkgs.nixlore.dev>
References: <559033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559033#issuecomment-6356636773
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559033`
Commit: [`de3719d65641270db5cae1108839703789e19543`](https://github.com/NixOS/nixpkgs/commit/de3719d65641270db5cae1108839703789e19543) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de3719d65641270db5cae1108839703789e19543..pull/559033/head))
Merge: [`b730500a58c1d2bd2d699036781ee6f2ed60f4b9`](https://github.com/NixOS/nixpkgs/commit/b730500a58c1d2bd2d699036781ee6f2ed60f4b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39890825255/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kr58pkx9iasyxff9spvw7b66i4377w69-python3.13-harlequin-postgres-1.5.0-dist \
  /nix/store/7ggjb2x98nfk5b4wx13psmvj2wsv304c-python3.14-harlequin-postgres-1.5.0 \
  /nix/store/dd01pr7ysrdbj56l0ms3wf3kiinrcyal-harlequin-2.16.2 \
  /nix/store/p13sw67zd0fdh3m601anzy93q95pp8ax-python3.13-harlequin-postgres-1.5.0 \
  /nix/store/nfkfhm9wrq2nascs10701wbfqhn69774-python3.14-harlequin-postgres-1.5.0-dist \
  /nix/store/x3jlqz8g96vf306nzdg2if0y596i6jb5-harlequin-2.16.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ws1hkzg6nz3ffi18w77pbhcgnghyjpwk-python3.14-harlequin-postgres-1.5.0 \
  /nix/store/i8f7f29q0dxpxz33nh5b219sj73qb258-harlequin-2.16.2 \
  /nix/store/h41vnqh9kx7vjgdqy120d30l91gmpjrc-python3.13-harlequin-postgres-1.5.0-dist \
  /nix/store/ra7bb3s48jn9k65kgnnf6vzqlmyz1yc6-python3.14-harlequin-postgres-1.5.0-dist \
  /nix/store/r2hmaar6nm4i6l4vyka6wya2423f4c5i-python3.13-harlequin-postgres-1.5.0 \
  /nix/store/2pa8xanvvsvg0xgadjcir3rjq3fhd05r-harlequin-2.16.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/knqqm1g9fzlwvxk1l36xr8d66rcdn6zq-python3.13-harlequin-postgres-1.5.0 \
  /nix/store/fjr1y825mybxyc8a1cfn8riycaiw29qn-python3.14-harlequin-postgres-1.5.0-dist \
  /nix/store/1g2hl3by2frfwaj2df0x3n1gqvgdaivp-python3.14-harlequin-postgres-1.5.0 \
  /nix/store/iz79r8zqy05n0plbqzvcli4pbnwj1dv3-python3.13-harlequin-postgres-1.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.harlequin-postgres
- python314Packages.harlequin-postgres
- harlequin

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.harlequin-postgres
- python314Packages.harlequin-postgres
- harlequin

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- harlequin

  :white_check_mark: 2 packages built:

- python313Packages.harlequin-postgres
- python314Packages.harlequin-postgres
