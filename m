From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ga4gh: 2.3.3 -> 2.4.0-a6
Date: Sat, 14 Nov 2026 23:54:55 +0000
Message-ID: <588184.c6886193776@nixpkgs.nixlore.dev>
In-Reply-To: <588184@nixpkgs.nixlore.dev>
References: <588184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588184#issuecomment-6886193776
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588184`
Commit: [`ff0001e731f57dbec084e89dea8b7a581f6e600a`](https://github.com/NixOS/nixpkgs/commit/ff0001e731f57dbec084e89dea8b7a581f6e600a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff0001e731f57dbec084e89dea8b7a581f6e600a..pull/588184/head))
Merge: [`6b7fd0736b3afd9b828c4617a9419b58dde650c5`](https://github.com/NixOS/nixpkgs/commit/6b7fd0736b3afd9b828c4617a9419b58dde650c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43655191740/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5wqp64wxgvlnhp5kb3z6vaghm5ska0x-python3.13-ga4gh.vrs-2.4.0-a6-dist \
  /nix/store/4szcljaz5brfsr4l8mc0snjyg3m9q174-python3.14-ga4gh.vrs-2.4.0-a6 \
  /nix/store/dz48n18qgwswz5br1qqmrlk0nspakf7k-python3.14-ga4gh.vrs-2.4.0-a6-dist \
  /nix/store/87qb5wd4k972d78bw7c10nipg7v19kr1-python3.13-ga4gh.vrs-2.4.0-a6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3z83qksbslqd0g9bmsb4v1g2jj49g1c1-python3.13-ga4gh.vrs-2.4.0-a6 \
  /nix/store/zisg5hcxqb34hj32byzld339xhk22g52-python3.14-ga4gh.vrs-2.4.0-a6 \
  /nix/store/ni6xmgvywdw15fc5r1r6vmzjggzi5s2h-python3.14-ga4gh.vrs-2.4.0-a6-dist \
  /nix/store/jv8ckr21hqg17b58ihcabwgdq6jan0f8-python3.13-ga4gh.vrs-2.4.0-a6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/126kcjrmfhqyncbixb2lfx4ddl8hf2z8-python3.14-ga4gh.vrs-2.4.0-a6 \
  /nix/store/65dmwpbfdrrd0p52kzx15sdn7kdv5gal-python3.13-ga4gh.vrs-2.4.0-a6-dist \
  /nix/store/l1pvvvmv0jrv4lafqpsfi5h71r9510qm-python3.13-ga4gh.vrs-2.4.0-a6 \
  /nix/store/1mj6lyy0wfj8q0n4b57z7c700hyv74ws-python3.14-ga4gh.vrs-2.4.0-a6-dist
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
