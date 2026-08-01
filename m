From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu: enable __structuredAttrs and strictDeps
Date: Sat, 01 Aug 2026 17:35:13 +0000
Message-ID: <548140.c5152579420@nixpkgs.nixlore.dev>
In-Reply-To: <548140@nixpkgs.nixlore.dev>
References: <548140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548140#issuecomment-5152579420
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548140 --checkout commit -p cryptomator -p zulu8 -p zulu11 -p zulu17 -p zulu21 -p zulu25`
Commit: [`f49b48c48e3047f02a9d7cb9ad5577ca44b37014`](https://github.com/NixOS/nixpkgs/commit/f49b48c48e3047f02a9d7cb9ad5577ca44b37014) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f49b48c48e3047f02a9d7cb9ad5577ca44b37014..pull/548140/head))
Merge: [`228605e634a5aec366af7d4c54e16cbb79301db8`](https://github.com/NixOS/nixpkgs/commit/228605e634a5aec366af7d4c54e16cbb79301db8)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/30710499410/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/k7rffdk4n4181j1kcp2sw4dm088f8wsp-zulu-ca-jdk-17.0.19 \
  /nix/store/8nzwjm0lca2njzkd2w311hp96np5bh7k-zulu-ca-jdk-21.0.11 \
  /nix/store/id6jszagxmfalvvii014ga72n9zcnp3j-zulu-ca-jdk-11.0.31 \
  /nix/store/f04n1a1mznsqqykx87s5qwsawwqbx1l5-zulu-ca-jdk-25.0.3 \
  /nix/store/ijr7rzz80i8jiy794rxfhdpp5jb9ml5m-zulu-ca-jdk-8.0.492 \
  /nix/store/4cf1nfhkyp4ryf0g43j8m5f1wr87k23d-cryptomator-1.19.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/xhgc6xvja97fkq1wkjlh1pixzhlnv2rp-zulu-ca-jdk-21.0.11 \
  /nix/store/l0rgcj8m90z6ia1q2j3fs6kzzkl8z2s2-zulu-ca-jdk-25.0.3 \
  /nix/store/i9g97lx4s3cng5qy00289s41w7ibia9b-zulu-ca-jdk-17.0.19 \
  /nix/store/m86yyj2q2gm3avy5vg0p738ff1v8d2ps-zulu-ca-jdk-11.0.31 \
  /nix/store/r0wxcdg1w5j4057b1jl925ldyqdwab1l-zulu-ca-jdk-8.0.492
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/sq02y5hjbjk3arxbhpnlfnk44cxxvvnx-zulu-ca-jdk-21.0.11 \
  /nix/store/ajhcvnb1hdggqwwidh6sppgx84pqgqpl-zulu-ca-jdk-25.0.3 \
  /nix/store/08zglkamckg36xd7xfzl81zx2075jwrs-zulu-ca-jdk-17.0.19 \
  /nix/store/ip7w1pp7512q8g70pr6cz0dgkw6i64si-zulu-ca-jdk-11.0.31 \
  /nix/store/gpnqs11dr4dlf4b6p4n7rrs2wwpjkxwk-zulu-ca-jdk-8.0.492
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cryptomator
- zulu11
- zulu17
- zulu21
- zulu25
- zulu8

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- zulu11
- zulu17
- zulu21
- zulu25
- zulu8

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- zulu11
- zulu17
- zulu21
- zulu25
- zulu8
