From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: 0.5.5 -> 0.5.7
Date: Tue, 20 Oct 2026 08:37:40 +0000
Message-ID: <573997.c6286953540@nixpkgs.nixlore.dev>
In-Reply-To: <573997@nixpkgs.nixlore.dev>
References: <573997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573997#issuecomment-6286953540
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573997`
Commit: [`31421ff6671679bb0b88b454290d95b7b48c1933`](https://github.com/NixOS/nixpkgs/commit/31421ff6671679bb0b88b454290d95b7b48c1933) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31421ff6671679bb0b88b454290d95b7b48c1933..pull/573997/head))
Merge: [`a61e9b043e310fbbd2e20044938783ddc32e950b`](https://github.com/NixOS/nixpkgs/commit/a61e9b043e310fbbd2e20044938783ddc32e950b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39391392552/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m8cyka4rlmagv5sag98njsv7hdim57gk-raysession-0.18.0 \
  /nix/store/y9cg0h01ix05gaxspx1hyhqhaj076173-python3.14-jack-client-0.5.7-dist \
  /nix/store/1ad7g5liwawz522qff41najf7418jprj-python3.14-jack-client-0.5.7 \
  /nix/store/bfbmb8pix2bvzrvr1ngjh5569iqy9w8v-python3.13-jack-client-0.5.7-dist \
  /nix/store/fmv4r2wagspw9qgry50hi2lvrpll34i1-python3.13-jack-client-0.5.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rfxi11363pjh4xqgi76xp1bx4inbkdxj-python3.14-jack-client-0.5.7 \
  /nix/store/m94qii5vsf3fm56bnwkzvnvlqkxp9b49-python3.14-jack-client-0.5.7-dist \
  /nix/store/8z47vji6qgda81vfgzjjka80bjjb56s6-raysession-0.18.0 \
  /nix/store/dj3dn0kg472dmj9nx1w4y9mrw4nb14wr-python3.13-jack-client-0.5.7 \
  /nix/store/1i4ghimfs3vxszrr3nh8ymz2vdmax85c-python3.13-jack-client-0.5.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h7zjipgr5xba5i567g34dnzvsgwy00zb-python3.13-jack-client-0.5.7-dist \
  /nix/store/35vd366jf29bcsb21bxzbn3p18p1694m-python3.14-jack-client-0.5.7-dist \
  /nix/store/77hx1n438ph3i041djp5gy5j8flzzg4m-python3.14-jack-client-0.5.7 \
  /nix/store/2nynk5wns4rcz25wsv82f5n9mgw39sq7-python3.13-jack-client-0.5.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.jack-client
- python313Packages.jack-client
- raysession

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.jack-client
- python314Packages.jack-client
- raysession

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.jack-client
- python314Packages.jack-client
