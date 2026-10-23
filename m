From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.8.4 -> 2.1.1
Date: Fri, 23 Oct 2026 03:50:13 +0000
Message-ID: <558201.c6356928092@nixpkgs.nixlore.dev>
In-Reply-To: <558201@nixpkgs.nixlore.dev>
References: <558201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558201#issuecomment-6356928092
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558201`
Commit: [`d0fd5e1c07aa29e17ea65b7bc7688b348abfb511`](https://github.com/NixOS/nixpkgs/commit/d0fd5e1c07aa29e17ea65b7bc7688b348abfb511) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0fd5e1c07aa29e17ea65b7bc7688b348abfb511..pull/558201/head))
Merge: [`92a33799ce934a904653746618a55ef602d630a3`](https://github.com/NixOS/nixpkgs/commit/92a33799ce934a904653746618a55ef602d630a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39896364115/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iha2gd6z64nksbf0fh29yhsyl4qp02qd-octave-11.3.0-financial-0.5.4 \
  /nix/store/l5lg3xcn136k7kfxfc75svp3kqbgw5id-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/kphaw9spzciz9522c1rs6fhmpggmdqlh-octave-11.3.0-statistics-2.0.0 \
  /nix/store/g57v94gdsm5y9y1hw4bmv0qm3m7mfjlg-octave-11.3.0-optim-1.6.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ixbrl0x8565k2kw6x3nm7cf2lq0shqva-octave-11.3.0-statistics-2.0.0 \
  /nix/store/n1ni4bh9j58ilsg2sizvhkccb6g3w02v-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/binmy4sbym2fc2fbgf74d8bisx73h6fd-octave-11.3.0-financial-0.5.4 \
  /nix/store/c9f681mjkdarnz28qydr437y3cq62qf0-octave-11.3.0-optim-1.6.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z45dvp75f75qxin8jkvqk467ir9zra92-octave-11.3.0-optim-1.6.3 \
  /nix/store/60ldjd6jl3xj70r3gsm4biibd9cjik7p-octave-11.3.0-financial-0.5.4 \
  /nix/store/v6yx3c8ml2y9z96b1a5xja7gx8ydmnw2-octave-11.3.0-statistics-2.0.0 \
  /nix/store/dany2f8qn62hvmzlh9y11big6d4scpdh-octave-11.3.0-ncarray-1.0.6
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- octavePackages.financial
- octavePackages.statistics
- octavePackages.ncarray
- octavePackages.optim

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- octavePackages.financial
- octavePackages.statistics
- octavePackages.optim
- octavePackages.ncarray

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- octavePackages.financial
- octavePackages.ncarray
- octavePackages.optim
- octavePackages.statistics
