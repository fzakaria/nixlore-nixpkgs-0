From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usearch: patch cmake instead of installing files manually
Date: Mon, 23 Nov 2026 18:47:47 +0000
Message-ID: <592144.c7110663709@nixpkgs.nixlore.dev>
In-Reply-To: <592144@nixpkgs.nixlore.dev>
References: <592144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592144#issuecomment-7110663709
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 592144`
Commit: [`1d9b44ec107d04c55fe1e45dd9f3fc0ec102c7dc`](https://github.com/NixOS/nixpkgs/commit/1d9b44ec107d04c55fe1e45dd9f3fc0ec102c7dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d9b44ec107d04c55fe1e45dd9f3fc0ec102c7dc..pull/592144/head))
Merge: [`fcc7f6619f81e76f876b60bbfd997f700c379c71`](https://github.com/NixOS/nixpkgs/commit/fcc7f6619f81e76f876b60bbfd997f700c379c71)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45241112129/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/6l29xvsvg7xd63a3v2w2c9mlscakxg8w-usearch-2.26.0-dev \
  /nix/store/apzx2fbwl2ywl8p65yw4yh65danvgsji-python3.13-usearch-2.26.0-dist \
  /nix/store/ldp2gng7wv93awibhw8k7f3aznjvvw6y-usearch-2.26.0 \
  /nix/store/nxb3p7kyx5badylczwziy6698vzgyxdr-python3.13-usearch-2.26.0 \
  /nix/store/cj2w3ina4r1p8dsaq2gwdgsvqi23mb8v-python3.14-usearch-2.26.0 \
  /nix/store/rldqlsb4m3cy9x9ygg7pw2fl1zpilz0b-python3.14-usearch-2.26.0-dist \
  /nix/store/4drlrfjyxj4cvay0hg3r4amkqm4v4mmi-usearch-2.26.0-lib
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/l1cp0m61gp3r1vhrnrwlqrpvgzcr4xhi-usearch-2.26.0 \
  /nix/store/cscb0gifwgj9lnlnw5dpx1bng7vcg83r-usearch-2.26.0-dev \
  /nix/store/7isg8ivjpg6k5wwq8w7inh0yl1sz4jhs-python3.13-usearch-2.26.0 \
  /nix/store/xnjzcalabd1i8ajwp5ai7jgwhrpac4zj-usearch-2.26.0-lib \
  /nix/store/kkvaf4six69s3si9swrs3686k0dklgdw-python3.14-usearch-2.26.0-dist \
  /nix/store/hhlgqniiwq7ppkn2kmhprgnx2sn57bwy-python3.14-usearch-2.26.0 \
  /nix/store/2690ksqqmmq1jmfvg1gbfx7fsi3kv8p0-python3.13-usearch-2.26.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 3 packages built:

- python314Packages.usearch
- usearch
- python313Packages.usearch

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 3 packages built:

- python314Packages.usearch
- usearch
- python313Packages.usearch
