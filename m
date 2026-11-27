From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ga4gh: 2.3.3 -> 2.4.0-a6
Date: Fri, 27 Nov 2026 05:24:09 +0000
Message-ID: <593537.c7210604215@nixpkgs.nixlore.dev>
In-Reply-To: <593537@nixpkgs.nixlore.dev>
References: <593537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593537#issuecomment-7210604215
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593537`
Commit: [`45505b680bae2f55050c475bce4ba19dafaa8520`](https://github.com/NixOS/nixpkgs/commit/45505b680bae2f55050c475bce4ba19dafaa8520) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45505b680bae2f55050c475bce4ba19dafaa8520..pull/593537/head))
Merge: [`018b55da9fd142c71cc076a06914add1a5fca8be`](https://github.com/NixOS/nixpkgs/commit/018b55da9fd142c71cc076a06914add1a5fca8be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45944946749/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5gmkfz6bnq2k0drl9dx5gmqwrw6zpxjf-python3.14-ga4gh.vrs-2.4.0-a6-dist \
  /nix/store/8w564hgcyl6f63mal220m4plvw6lh79y-python3.13-ga4gh.vrs-2.4.0-a6 \
  /nix/store/f9q2lf47dhn045sbrh85fjqa5vlqqkcf-python3.13-ga4gh.vrs-2.4.0-a6-dist \
  /nix/store/fnjkzykzfbdk3w2qi6m035h8pplypx1k-python3.14-ga4gh.vrs-2.4.0-a6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5162f9iai9biryfr9bsk0sq98nwbcyky-python3.13-ga4gh.vrs-2.4.0-a6-dist \
  /nix/store/21k420jry3l2x3dkx0mhkmbwczw5lkyw-python3.13-ga4gh.vrs-2.4.0-a6 \
  /nix/store/q8mhhjrn1p06nvfpm2iq5q0q25q5pnp1-python3.14-ga4gh.vrs-2.4.0-a6 \
  /nix/store/9c84fh7km872mx70bn1lx1m1x8ls6r3i-python3.14-ga4gh.vrs-2.4.0-a6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8wg6w1yi5ndw6201i00ldviayg6vvanz-python3.14-ga4gh.vrs-2.4.0-a6 \
  /nix/store/icn8xbjg6hkj1vr7ybk1nkmxb1c4i39a-python3.13-ga4gh.vrs-2.4.0-a6-dist \
  /nix/store/3cbmakal3b40rcd57n3sfkq4pg5qkr73-python3.13-ga4gh.vrs-2.4.0-a6 \
  /nix/store/cnksm20djn8g8bskbd7k9vzqqvjpbl27-python3.14-ga4gh.vrs-2.4.0-a6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.ga4gh
- python314Packages.ga4gh

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.ga4gh
- python313Packages.ga4gh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.ga4gh
- python314Packages.ga4gh
