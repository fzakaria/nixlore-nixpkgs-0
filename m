From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stringzilla: 5.0.3 -> 5.0.7
Date: Tue, 04 Aug 2026 10:37:25 +0000
Message-ID: <549083.c5177856482@nixpkgs.nixlore.dev>
In-Reply-To: <549083@nixpkgs.nixlore.dev>
References: <549083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549083#issuecomment-5177856482
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549083`
Commit: [`7b9b68ea2fbca806df1e57850ec03bc4bd219422`](https://github.com/NixOS/nixpkgs/commit/7b9b68ea2fbca806df1e57850ec03bc4bd219422) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b9b68ea2fbca806df1e57850ec03bc4bd219422..pull/549083/head))
Merge: [`2fb05db6df1ad6074e6805660d6bc08d44020e76`](https://github.com/NixOS/nixpkgs/commit/2fb05db6df1ad6074e6805660d6bc08d44020e76)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/30900759716/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/bynv3sf8sgb16vn2bwpbh9ph0k4addzm-python3.14-albucore-0.2.4-dist \
  /nix/store/vnpdxyjxil19zb4frr4xkdji0qn2sv31-python3.13-albucore-0.2.4 \
  /nix/store/if7yzwaiww2077s3dwddhgrvbncfrhl3-python3.14-stringzilla-5.0.7 \
  /nix/store/gcgqgxrkxqq8wwr92fdsaslnr09k2313-python3.13-stringzilla-5.0.7 \
  /nix/store/bmnqhfa23g8zccx03gznlsh14f746pmv-python3.14-albucore-0.2.4 \
  /nix/store/0c56yy5m01z8g7lzx409h81sw1rchird-python3.13-albumentationsx-2.3.3 \
  /nix/store/hbxxpkglpj5mis5hpswymaj0901k8x2x-python3.14-albumentationsx-2.3.3 \
  /nix/store/15bddqmkn7wc7c1i1dy030islv2npfip-python3.13-albumentationsx-2.3.3-dist \
  /nix/store/v2amnxnqvqhk5kmqrckxr6ipn5b4j4gx-python3.14-albumentationsx-2.3.3-dist \
  /nix/store/6139r97alidqkybw234v6k02pfbwn6s7-python3.13-albucore-0.2.4-dist \
  /nix/store/xlnig8bznhd5glmgshf712cb55s696bi-python3.14-stringzilla-5.0.7-dist \
  /nix/store/ggkaj66pmxnb5xhkbgywmkkn4gri8k6x-python3.13-stringzilla-5.0.7-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/0f8ajx1p80rj36wmvcw5w6b7mwx6skqx-python3.13-albucore-0.2.4 \
  /nix/store/v2k2jkz67342f7i8fgqxp4y23fd9h5ni-python3.14-albumentationsx-2.3.3 \
  /nix/store/w0cx6g7iy29qnhnk55j0n1h3i27p6cq2-python3.14-albumentationsx-2.3.3-dist \
  /nix/store/s00sba6d71c6k7c2078xvlqr83g0gpy5-python3.13-stringzilla-5.0.7 \
  /nix/store/wnb8vmylr4djjgnrczlfav0gciw76axg-python3.13-stringzilla-5.0.7-dist \
  /nix/store/lwqyv5ajmmy92b71bcd223bb3xqkfi8a-python3.14-stringzilla-5.0.7-dist \
  /nix/store/4h3mywbinvwz0c4j9w09y2w1fj2s7ffi-python3.13-albumentationsx-2.3.3-dist \
  /nix/store/19xfxsnckagmniq4fvcsa8r96jvi1yml-python3.14-albucore-0.2.4 \
  /nix/store/wgv9q2a3rr8hary0hzmxq5zq1n52yxd6-python3.14-albucore-0.2.4-dist \
  /nix/store/rnda1q9ljm976wlx3j1z7jpgffpjhj1g-python3.13-albumentationsx-2.3.3 \
  /nix/store/b4cy8kqvz7fv79k9dnakjh42jlcxil6l-python3.14-stringzilla-5.0.7 \
  /nix/store/9vklcjc78zi05pkvnmqddl11qadp6pv8-python3.13-albucore-0.2.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/k7w5fvxdkldz7hzlx7h4gzm4fdl3c7nn-python3.14-albumentationsx-2.3.3 \
  /nix/store/r59c0dr9ihw66ck79gm5s5ymzy97fh1b-python3.13-albucore-0.2.4 \
  /nix/store/7q7dd1vs7nxbvxpwn2sjy554f9xya40j-python3.14-albucore-0.2.4-dist \
  /nix/store/xfv37ficjzjqcc6bhdd6jb9nkywqxqy4-python3.13-albucore-0.2.4-dist \
  /nix/store/mhjflnmlqvb03zmbgfih0bzfiljf5nzs-python3.14-albumentationsx-2.3.3-dist \
  /nix/store/qcjv8160f9nm0853z7qg5ch267hmxnpk-python3.13-albumentationsx-2.3.3-dist \
  /nix/store/4l5sqxmq43l429z9by23gsnv8csp3jpq-python3.14-stringzilla-5.0.7-dist \
  /nix/store/2fjnw8bzihsx8hfg3hfb80d898ry6zrr-python3.13-stringzilla-5.0.7 \
  /nix/store/yb6v7bhwwrp7xjr9y0q3n0ipdgjqnw6c-python3.14-albucore-0.2.4 \
  /nix/store/y3zdj35sf4n5zvm15l7asnfikjrgvhbj-python3.13-stringzilla-5.0.7-dist \
  /nix/store/g21mvwnpj7j2gdizsczwv6g26ixiwj9j-python3.13-albumentationsx-2.3.3 \
  /nix/store/jfs2w735bbzal1qqmbclnwgpm2s59z3i-python3.14-stringzilla-5.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.albucore
- python313Packages.albumentationsx
- python313Packages.stringzilla
- python314Packages.albucore
- python314Packages.albumentationsx
- python314Packages.stringzilla

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.albucore
- python313Packages.albumentationsx
- python313Packages.stringzilla
- python314Packages.albucore
- python314Packages.albumentationsx
- python314Packages.stringzilla

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- python313Packages.albucore
- python313Packages.albumentationsx
- python313Packages.stringzilla
- python314Packages.albucore
- python314Packages.albumentationsx
- python314Packages.stringzilla
