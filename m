From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.plpgsql_check: 2.10.15 -> 2.10.16
Date: Fri, 30 Oct 2026 05:54:19 +0000
Message-ID: <579938.c6516052325@nixpkgs.nixlore.dev>
In-Reply-To: <579938@nixpkgs.nixlore.dev>
References: <579938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579938#issuecomment-6516052325
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579938`
Commit: [`916006a34c5a7b59ac7c9350f1d85caaba914004`](https://github.com/NixOS/nixpkgs/commit/916006a34c5a7b59ac7c9350f1d85caaba914004) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/916006a34c5a7b59ac7c9350f1d85caaba914004..pull/579938/head))
Merge: [`ceee8169c94d948b3ac2cf0e3a87653b36d1dd32`](https://github.com/NixOS/nixpkgs/commit/ceee8169c94d948b3ac2cf0e3a87653b36d1dd32)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41010743078/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8nsx044149q9vkk336csvlpfszsqmmzm-plpgsql-check-2.10.16 \
  /nix/store/30d0n59qkmc3pvsd4gfy552jsw9nl9gy-plpgsql-check-2.10.16 \
  /nix/store/5wv73lfpnz9s6bl78m2c0a0icsn71lip-plpgsql-check-2.10.16 \
  /nix/store/77kyshljdnwvrclqmdwppp61bm189rd5-plpgsql-check-2.10.16 \
  /nix/store/2sxp8k21mnqqa1yw9wq7r9bk15as11is-plpgsql-check-2.10.16 \
  /nix/store/c1d0mg6cwin71akim7d6a71j49yx136v-plpgsql-check-2.10.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vdvrdv150sj3li1hxqq58pv57k2890k1-plpgsql-check-2.10.16 \
  /nix/store/9d70nd1m298vq5xqiwhfl6jgvlkxwvki-plpgsql-check-2.10.16 \
  /nix/store/7lphdvfc43c9wjhnxa19sykcvjqxk06i-plpgsql-check-2.10.16 \
  /nix/store/mmxbbhnz62mf4w5rvz9idqkvq2kqzmrq-plpgsql-check-2.10.16 \
  /nix/store/gm0wdwq2vs22c8b3ai42x7ypn0wq08h8-plpgsql-check-2.10.16 \
  /nix/store/cz6bm1naddhqcwlrgicj5f1hpn6fpygn-plpgsql-check-2.10.16
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- postgresql14Packages.plpgsql_check
- postgresql17Packages.plpgsql_check
- postgresqlPackages.plpgsql_check (postgresql18Packages.plpgsql_check)
- postgresql19Packages.plpgsql_check
- postgresql16Packages.plpgsql_check
- postgresql15Packages.plpgsql_check

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- postgresql14Packages.plpgsql_check
- postgresql17Packages.plpgsql_check
- postgresql15Packages.plpgsql_check
- postgresql19Packages.plpgsql_check
- postgresql16Packages.plpgsql_check
- postgresqlPackages.plpgsql_check (postgresql18Packages.plpgsql_check)
