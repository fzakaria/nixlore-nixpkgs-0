From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: 2.1.4 -> 2.1.5
Date: Tue, 24 Nov 2026 05:33:14 +0000
Message-ID: <592378.c7123055681@nixpkgs.nixlore.dev>
In-Reply-To: <592378@nixpkgs.nixlore.dev>
References: <592378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592378#issuecomment-7123055681
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592378`
Commit: [`7d5ffaaf8ff2295b983c0496d737e3ca643f888f`](https://github.com/NixOS/nixpkgs/commit/7d5ffaaf8ff2295b983c0496d737e3ca643f888f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d5ffaaf8ff2295b983c0496d737e3ca643f888f..pull/592378/head))
Merge: [`a2b11ae0d575d323c53e6b021bdb1ae53af8e73b`](https://github.com/NixOS/nixpkgs/commit/a2b11ae0d575d323c53e6b021bdb1ae53af8e73b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325526424/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klsp70kw52hbll7xwzd074hfigl3bz1h-python3.14-hepdata-converter-0.3.3 \
  /nix/store/pqwvxbrxsg6c3ffz8c6mfqnb5mia707x-rivet-4.1.3 \
  /nix/store/1d2w2q7wq3vgs79rmi20niky4738kn47-python3.13-hepdata-converter-0.3.3 \
  /nix/store/9hdj7z0ypma2if6qr1r7c1as2nfz55sr-yoda-2.1.5 \
  /nix/store/kzs1g3bsnqkib5nwmb7ncq7f4zmahy62-professor-2.5.8 \
  /nix/store/n5fy95msng8nvl86rrpkvlal4sdk5scl-yoda-2.1.5 \
  /nix/store/bg7rqa6abpjmmqk2yci4qsni68f31in9-rivet-4.1.3 \
  /nix/store/mp7xnvm0slhgml0jazdncda8wpfsy51f-fastnlo-toolkit-2.5.0-2826 \
  /nix/store/7q338m7yr6lrmqa62j8xn3igbdrc3aa1-herwig-7.3.0 \
  /nix/store/fjpcvz1acicl3zw9676yjv7k548f42z1-fastnlo-toolkit-2.5.0-2826 \
  /nix/store/3wlrz6rmwi7nf854sqnhcp310bkswr7q-python3.13-hepdata-converter-0.3.3-dist \
  /nix/store/2i5iv1in2qh897zpyk2z3qdy8l6jf1j3-python3.14-hepdata-converter-0.3.3-dist \
  /nix/store/c944z8wclfg1cqzbrf680gpq41k6j5y1-yoda-2.1.5 \
  /nix/store/iwvas57pi7xp1ac27k6fy4hmis1cpw06-thepeg-2.3.0 \
  /nix/store/cxxc1xm7pnxf2cx8x2df0hnb3a9vv97g-fastnlo-toolkit-2.5.0-2826
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jnl9z7vhdym4qqmbqbwbyah4hz29cpca-thepeg-2.3.0 \
  /nix/store/3q0q5j4af4q57nh3g22nqsmmhg6djyy1-fastnlo-toolkit-2.5.0-2826 \
  /nix/store/q4h70491igg6zpjnkx0jds9adxs64l4b-rivet-4.1.3 \
  /nix/store/ljpjf97rk5mjz79ibw4rhzsk4mhrgy9c-yoda-2.1.5 \
  /nix/store/6qlqsly0dg5qcs2sncijls5fynp5ny43-fastnlo-toolkit-2.5.0-2826 \
  /nix/store/45isfnzd9yqy6dhylfd323r5n0cp7bgf-fastnlo-toolkit-2.5.0-2826 \
  /nix/store/b3nf7abqinrm91hdnqh4jlyq8vwpafjy-rivet-4.1.3 \
  /nix/store/g6bac8qhk22q2dv8iyzazxq9ivgcf4vn-yoda-2.1.5 \
  /nix/store/zp7spilicm0732smk43a7ncs8gkvshf8-python3.14-hepdata-converter-0.3.3-dist \
  /nix/store/3dpqys9kk7nbs9djawczpab7smfadzhp-yoda-2.1.5 \
  /nix/store/vzqazsshvllpcra270z1zisqgymzw2i0-python3.13-hepdata-converter-0.3.3 \
  /nix/store/im26xakgda71ln19gi3dk3g9hvp1prhr-professor-2.5.8 \
  /nix/store/1mqvppma8r63bfzi3n0q7srmlsfnffsg-python3.14-hepdata-converter-0.3.3 \
  /nix/store/vi2zdqkkvzn4azzcbjyqljz1g556maa2-python3.13-hepdata-converter-0.3.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0h8r8dmjy8knr05njv08vfkgggl67x3-yoda-2.1.5 \
  /nix/store/9jvbwqd2n50h9ih2nr9566iifg8fcicx-python3.13-hepdata-converter-0.3.3 \
  /nix/store/600w8ry5vmwyjnwpf269bknag5sl1b4h-python3.13-hepdata-converter-0.3.3-dist \
  /nix/store/66nk3zzv1hj8p73m64pwv3cnvzikbrcc-python3.14-hepdata-converter-0.3.3 \
  /nix/store/yh3wxrkwznmi9xkz7i77984xbqgfrg4i-rivet-4.1.3 \
  /nix/store/8ipv0jr2gd2i3p5rl18w4j546dzzz0jg-professor-2.5.8 \
  /nix/store/wy09k8ckyw53izjxi127birlrbr6vmpc-python3.14-hepdata-converter-0.3.3-dist \
  /nix/store/pmjwvgvcb5klgyp0l4dlzwg0rdlbhx7w-yoda-2.1.5 \
  /nix/store/pqzaz625p3c87f1fpv87hxy41y8bj1cb-yoda-2.1.5 \
  /nix/store/l4y3flvnm3la2x94rg0yg72dj7vj99bc-rivet-4.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- professor
- fastnlo-toolkit
- herwig
- python313Packages.hepdata-converter
- python313Packages.yoda
- python313Packages.rivet
- python314Packages.hepdata-converter
- rivet (python314Packages.rivet)
- yoda (python314Packages.yoda)
- thepeg
- yoda-with-root
- python313Packages.fastnlo-toolkit
- python314Packages.fastnlo-toolkit

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- professor
- fastnlo-toolkit
- python313Packages.hepdata-converter
- python313Packages.yoda
- python314Packages.fastnlo-toolkit
- python314Packages.hepdata-converter
- python313Packages.fastnlo-toolkit
- yoda (python314Packages.yoda)
- rivet (python314Packages.rivet)
- yoda-with-root
- thepeg
- python313Packages.rivet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- professor
- python313Packages.hepdata-converter
- python313Packages.rivet
- python313Packages.yoda
- python314Packages.hepdata-converter
- rivet (python314Packages.rivet)
- yoda (python314Packages.yoda)
- yoda-with-root
