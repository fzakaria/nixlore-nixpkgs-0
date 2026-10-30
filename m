From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 16.1.3 -> 16.1.4
Date: Fri, 30 Oct 2026 09:25:02 +0000
Message-ID: <579567.c6519425751@nixpkgs.nixlore.dev>
In-Reply-To: <579567@nixpkgs.nixlore.dev>
References: <579567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579567#issuecomment-6519425751
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579567`
Commit: [`f117bb5806cfb32a5e10f819cabc7754ac36af52`](https://github.com/NixOS/nixpkgs/commit/f117bb5806cfb32a5e10f819cabc7754ac36af52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f117bb5806cfb32a5e10f819cabc7754ac36af52..pull/579567/head))
Merge: [`7bf4cfd4ae3134bbfdf87c346fd59fabab36427a`](https://github.com/NixOS/nixpkgs/commit/7bf4cfd4ae3134bbfdf87c346fd59fabab36427a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41030785993/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bjyr8p4zvclb6c87mr73yyy60x17l80n-pgroonga-4.1.0 \
  /nix/store/v87ivz5cqb9mg7na960rrd07nxa3znia-pgroonga-4.1.0 \
  /nix/store/vx4alkh8z6nkfw17jrbs5iklk4k1y3wr-pgroonga-4.1.0 \
  /nix/store/hm2xq3is18prn042wraih8p7fl8sv3q8-pgroonga-4.1.0 \
  /nix/store/s08r4jv58a0avw2j68373f0855i90a1k-pgroonga-4.1.0 \
  /nix/store/g3wnlsk0115jncczhn9ph6cpcrwnhaz2-pgroonga-4.1.0 \
  /nix/store/zvpz05bz5w631m0r7zdqlg2ng566y2fm-groonga-16.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4z6ikap1ry26mq7ni3wz6iyhzpi88ks0-pgroonga-4.1.0 \
  /nix/store/nzac7rh4lnw7wj7yan5zbsx5vxjsb82d-pgroonga-4.1.0 \
  /nix/store/f6vcvc2n7kivj2ms8xn88926bni92czi-pgroonga-4.1.0 \
  /nix/store/pqbz7mznxlgd1whymaw7nwnqy1bvhny1-pgroonga-4.1.0 \
  /nix/store/b3sw38vqacibs10wianqdr16am1rhwsr-pgroonga-4.1.0 \
  /nix/store/v52g7wvrcard0d1avn3gwzg5wn4xhm9d-groonga-16.1.4 \
  /nix/store/r0230fkh58dj4c2gyxil6ambkfzq3har-pgroonga-4.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgawbkgnmzlmg8ihh1frrg2xa0b72903-pgroonga-4.1.0 \
  /nix/store/mn0ysf35fz8knxywgsr30x6msvw52sh3-pgroonga-4.1.0 \
  /nix/store/3al2y4qm0b0zmrdv3gic324xqczxsr58-groonga-16.1.4 \
  /nix/store/cayirfnjs8a83cbs5qnzldg4lp412iha-pgroonga-4.1.0 \
  /nix/store/w0dsir1xx0lc6apbsnkpqd35lyknicgn-pgroonga-4.1.0 \
  /nix/store/bb97709038ynglkj6ay3sdv8zv8wla3y-pgroonga-4.1.0 \
  /nix/store/zd5jrsk4g796jmk27qkx2bjqqcnd8c2s-pgroonga-4.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- groonga
- postgresql14Packages.pgroonga
- postgresql17Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql18Packages.pgroonga)
- postgresql19Packages.pgroonga
- postgresql15Packages.pgroonga
- postgresql16Packages.pgroonga

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- groonga
- postgresql14Packages.pgroonga
- postgresql17Packages.pgroonga
- postgresql16Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql18Packages.pgroonga)
- postgresql19Packages.pgroonga
- postgresql15Packages.pgroonga

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- groonga
- postgresql14Packages.pgroonga
- postgresql15Packages.pgroonga
- postgresql16Packages.pgroonga
- postgresql17Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql18Packages.pgroonga)
- postgresql19Packages.pgroonga
