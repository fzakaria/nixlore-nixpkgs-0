From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: 1229 -> 1235
Date: Mon, 21 Sep 2026 07:53:14 +0000
Message-ID: <565036.c5757198001@nixpkgs.nixlore.dev>
In-Reply-To: <565036@nixpkgs.nixlore.dev>
References: <565036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565036#issuecomment-5757198001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 565036`
Commit: [`0453d5aa2d107a354bdf95b05ebbc1746bc17639`](https://github.com/NixOS/nixpkgs/commit/0453d5aa2d107a354bdf95b05ebbc1746bc17639) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0453d5aa2d107a354bdf95b05ebbc1746bc17639..pull/565036/head))
Merge: [`49a96f39583b1f59fb9c71b243326e0d7b111eb1`](https://github.com/NixOS/nixpkgs/commit/49a96f39583b1f59fb9c71b243326e0d7b111eb1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/35574413420/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lw8pc1jbh446jbpz3x72pd0lfps1iy6z-gogh-1235
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qaykd524anxnladzn0i6a4y60gdjgii9-gogh-1235
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3wqj6rg5b00gwildirwxgs0wril3jgnv-gogh-1235
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gogh
