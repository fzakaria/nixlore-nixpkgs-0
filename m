From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmamba: 2.6.2 -> 2.9.0
Date: Sun, 16 Aug 2026 04:07:11 +0000
Message-ID: <527994.c5305651615@nixpkgs.nixlore.dev>
In-Reply-To: <527994@nixpkgs.nixlore.dev>
References: <527994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527994#issuecomment-5305651615
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 527994`
Commit: [`ccd45701b9995e2dfe62a33b2a3767adc7ea93a4`](https://github.com/NixOS/nixpkgs/commit/ccd45701b9995e2dfe62a33b2a3767adc7ea93a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccd45701b9995e2dfe62a33b2a3767adc7ea93a4..pull/527994/head))
Merge: [`c995cab98f7c3b9e3ff30de5367b835ba59e9322`](https://github.com/NixOS/nixpkgs/commit/c995cab98f7c3b9e3ff30de5367b835ba59e9322)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31925115645/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1bbyai17jkl5i6a68axl4494g2k19538-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/grn3bny1wmgd7bw9rzjbwww29k4pwsfb-python3.14-conda-26.5.2 \
  /nix/store/0av2sq4bhdqf86qgcglv9b5mza740cz9-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/32i46cifa02wflr4dqzvcrcqki0r9ndl-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/js7qvlp9rlnlzwxmv27z23r3dkvs2c5d-python3.13-conda-libmamba-solver-26.4.2 \
  /nix/store/crf2czf7bxsvxb5vg0hcgwh750x1v3xh-python3.14-libmambapy-2.9.0-dist \
  /nix/store/fh6ywgycyqj6n818bqwjjvhaz37mi5qr-python3.13-libmambapy-2.9.0-dist \
  /nix/store/wqn2sr01rnv3g4s8yjzsfwk1nh4l5hil-libmamba-2.9.0 \
  /nix/store/9criqagg2ji5jnpvdflcqi54vfxipj6s-python3.13-conda-26.5.2 \
  /nix/store/gdcgam47rnhsig1gydai5s5z3h24ymg5-micromamba-2.9.0 \
  /nix/store/6sj4mr28ma3fx9dbq1sf35xncdq1zza5-python3.14-libmambapy-2.9.0 \
  /nix/store/wh5qivv4h0wapvw4c0brxlh77f9r8qk1-python3.14-conda-26.5.2-dist \
  /nix/store/zn1jbvppk5z4fnhfz43lanc4d7l6a4pp-python3.13-conda-26.5.2-dist \
  /nix/store/s98hjsbamcw4dzh1glq6js9bwmkkqky6-mamba-cpp-2.9.0 \
  /nix/store/4zxd7zr4gas7aard35dzdqy52a8pwrwz-python3.13-libmambapy-2.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h53cn2xlb06i9rx9lp5nqli461c9f40c-python3.14-conda-26.5.2 \
  /nix/store/fq57841xhss2xda2gd85b011y1ylyx47-python3.14-libmambapy-2.9.0 \
  /nix/store/26yps5j4w3nxi9v307n857jmm6vp5vk7-python3.13-libmambapy-2.9.0 \
  /nix/store/nb7c6zs5fjx8pvcn7h29rbf1v753z1dp-libmamba-2.9.0 \
  /nix/store/kfp5dnngqmccnyjwsgxrc54k44ra2sbc-micromamba-2.9.0 \
  /nix/store/r4vd85h42bdrh1wdrcdbyxs3nwhn7cvv-mamba-cpp-2.9.0 \
  /nix/store/wh015p67j491y47hlrkqwyvhr5ii1rsx-python3.13-libmambapy-2.9.0-dist \
  /nix/store/blqqjm6fajzd1zv9hmzgq0gambw2g84k-python3.13-conda-26.5.2 \
  /nix/store/p49n228b5vrdcxbvkvsryplkfy11a2mf-python3.13-conda-libmamba-solver-26.4.2 \
  /nix/store/w70k06j56p06qj88wd69bgwv17y70k46-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/kwg6mw1784llb7578kfc479wi4k4q501-python3.14-conda-26.5.2-dist \
  /nix/store/wzq2l9dq45xy6v6dns96krm13din9pf9-python3.14-libmambapy-2.9.0-dist \
  /nix/store/1r4ldbdy8q7ivrmpvnsc0qd25a81nw92-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/avn0g47zn5sdawqs1zfsncjrysq6qlqj-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/4a4swpyac3ndhc3i53fy3mqw1b4vzi37-python3.13-conda-26.5.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jdpvg98fglq8rabp249s8277kvcv28hz-python3.13-conda-26.5.2-dist \
  /nix/store/0sdfasx6fghhvbjv5p2anrjlm4d3ag9p-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/iar1hbkw83wr6wi213nz7d10y5r6bv9n-python3.14-libmambapy-2.9.0 \
  /nix/store/nn36h2i696f50i81almxlkincfl7265c-python3.14-conda-26.5.2 \
  /nix/store/0ip3xcrmac2c8jpls8sncg9k9c40ar68-python3.14-libmambapy-2.9.0-dist \
  /nix/store/4xc5lkd6a85vq3h2sjb210zc49wbjwkj-libmamba-2.9.0 \
  /nix/store/bm7cd5s3av1kzqgjfpxx4q18lms93yl3-micromamba-2.9.0 \
  /nix/store/rwm110qbz4i1dykq9ylfi3cjzdknrgsh-python3.13-libmambapy-2.9.0 \
  /nix/store/f293crpwcvxx2ja1zmnhmjnlh6lwanin-python3.14-conda-26.5.2-dist \
  /nix/store/cyplg5svdv0hhsl6f3msxxjmzyxjlva4-python3.13-conda-26.5.2 \
  /nix/store/x6pkhm6z9hb60lgv2c037iwr75ww558a-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/nd10k1zajwmz2ckz6yyq9d57yfg2l31f-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/ls38vc62y3pddn9gjch8a255j818c02g-python3.13-libmambapy-2.9.0-dist \
  /nix/store/yy2bmn38l2vmdbhq835q3n43bngv60l2-mamba-cpp-2.9.0 \
  /nix/store/w3rzcplc5jl8hnjb5iv30lhp5isz54lb-python3.13-conda-libmamba-solver-26.4.2
```
---
### `x86_64-linux`
:white_check_mark: 9 packages built:

- libmamba
- mamba-cpp
- micromamba
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.libmambapy
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.libmambapy

---
### `aarch64-linux`
:white_check_mark: 9 packages built:

- libmamba
- mamba-cpp
- micromamba
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.libmambapy
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.libmambapy

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 9 packages built:

- libmamba
- mamba-cpp
- micromamba
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.libmambapy
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.libmambapy
