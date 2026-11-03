From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pykcs11: 1.5.18 -> 1.5.21
Date: Tue, 03 Nov 2026 14:12:19 +0000
Message-ID: <557650.c6606059600@nixpkgs.nixlore.dev>
In-Reply-To: <557650@nixpkgs.nixlore.dev>
References: <557650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557650#issuecomment-6606059600
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 557650`
Commit: [`c59a5e4cc71bc37c632486dc010a9991cf717733`](https://github.com/NixOS/nixpkgs/commit/c59a5e4cc71bc37c632486dc010a9991cf717733) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c59a5e4cc71bc37c632486dc010a9991cf717733..pull/557650/head))
Merge: [`1cab7125afa4c65dfa2b612e6ec2c6cf62538b73`](https://github.com/NixOS/nixpkgs/commit/1cab7125afa4c65dfa2b612e6ec2c6cf62538b73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41650345023/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ycz13i5kwxxfjrm1bzmayk080fcr4dr-python3.13-pykcs11-1.5.21-dist \
  /nix/store/zr93iqjg0fl0gl1r940a87w7212ikir5-python3.13-model-signing-1.1.1-dist \
  /nix/store/fxr09q1m0j3996fb4h09r7il447g7hpi-python3.13-pykcs11-1.5.21 \
  /nix/store/3idcgg83gphwnwc505har0s6v46lw5rw-python3.14-pykcs11-1.5.21-testout \
  /nix/store/ayxqi3zpb1hnm1ccl2033cp8abj8jvan-python3.14-pykcs11-1.5.21-dist \
  /nix/store/wjbs499a85sbw2jpafm4g4y5d4x6md2z-python3.14-model-signing-1.1.1 \
  /nix/store/msnq4b4gv7a7mnpcycsawxci8f8s0gjr-gnome-secrets-14.0 \
  /nix/store/9ps4610xfarnq2z1r20kz121m97rx4p6-python3.13-kagglehub-1.0.2-dist \
  /nix/store/l3i5hj5fmv5bqrhcbf02pc7znc1zhd5j-python3.13-kagglehub-1.0.2 \
  /nix/store/4ab93v5ijd2yji6d8ng1ydwr8r8wf6k9-python3.14-pykcs11-1.5.21 \
  /nix/store/b70khg8hnm7icp2n4vh8gvwizws7q0dn-python3.14-kagglehub-1.0.2 \
  /nix/store/zm5nnhgxidpnycb1433f41rk65r8idqf-python3.14-kagglehub-1.0.2-dist \
  /nix/store/78ryivid41alhlld3z3gimdk42yhxml3-python3.14-model-signing-1.1.1-dist \
  /nix/store/12jz0r36p92jp1asvcfghcplzdgwhrxq-python3.13-pykcs11-1.5.21-testout \
  /nix/store/8iba28s71dzm69ra49rq36il2aawbksd-python3.13-model-signing-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/07hppcp8vqdg85a2lfmrj4vdj2h84g2f-python3.13-pykcs11-1.5.21 \
  /nix/store/b3kix551q571xlydlskcz01j0fffzk7r-python3.13-pykcs11-1.5.21-testout \
  /nix/store/4icm3r8pv7xlidpmkdlnzz8m3gsvn5xp-python3.14-kagglehub-1.0.2 \
  /nix/store/7s7hwrhgrw67ams04lc9gfrxhn65z483-python3.14-model-signing-1.1.1 \
  /nix/store/d3m4ivjjq3vnlblzdl7zq5yckm4xdkpa-python3.13-kagglehub-1.0.2-dist \
  /nix/store/7yccxjwl0vkx1wakhmlnj31vn2707j89-gnome-secrets-14.0 \
  /nix/store/ppvrqwihcglcz16084iww6997x4py9j6-python3.13-model-signing-1.1.1 \
  /nix/store/8wlzcnmi95q991ig6m1fifdh4x5p0r23-python3.13-kagglehub-1.0.2 \
  /nix/store/p6l1926vb2r7k00svfnf5hh22ff6dbb5-python3.13-pykcs11-1.5.21-dist \
  /nix/store/814qb8jnwidihyi0b2valij9ly5qz6rr-python3.13-model-signing-1.1.1-dist \
  /nix/store/v57dqzpimc1vj1bnvksmjgc75x2rirh3-python3.14-pykcs11-1.5.21-dist \
  /nix/store/nfw2h4qbalh8fwdyqaaqwimd8v5bhgqk-python3.14-pykcs11-1.5.21 \
  /nix/store/xp5x83cnj1fh9d0sg75f6asvlfgmhh51-python3.14-kagglehub-1.0.2-dist \
  /nix/store/3icwqfc7lxzac53ywjbbsws4x9a9cvx0-python3.14-model-signing-1.1.1-dist \
  /nix/store/py6yj7cf372399vxvl8b4wpax88lvgb6-python3.14-pykcs11-1.5.21-testout
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y4328iizhm5b2n6q2cqq5b882i822c3a-python3.13-model-signing-1.1.1 \
  /nix/store/ishsdk88jq5zbph139fmy7m14pzhzbcd-python3.14-model-signing-1.1.1 \
  /nix/store/vlri3zd7dfp88lk7a4wzyaxy6dvwwp1i-python3.14-pykcs11-1.5.21 \
  /nix/store/zjqpsj9p0ckbdr74hs38lqkdfrvv3h5v-python3.14-pykcs11-1.5.21-testout \
  /nix/store/gvzkpld2k1xakiw3x1nq56ph2i5di04y-python3.14-pykcs11-1.5.21-dist \
  /nix/store/s3ns507k36gawvifyd50hqy7xwgggqa1-python3.13-pykcs11-1.5.21 \
  /nix/store/xi3lvhkci9ji02bf822zx0v2rcgwh7xm-python3.13-pykcs11-1.5.21-testout \
  /nix/store/wlh1pb3n0cxpb5lgrpaa324m9jl551iw-python3.13-pykcs11-1.5.21-dist \
  /nix/store/nfpqqg0lhdcnqvdxkixsdi4x4kykf5ma-python3.14-model-signing-1.1.1-dist \
  /nix/store/24zk6nxq7dmpzj4iyx1bz8dsl00x99b0-python3.13-model-signing-1.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.model-signing
- python313Packages.pykcs11
- python313Packages.kagglehub
- python314Packages.model-signing
- python314Packages.pykcs11
- python314Packages.kagglehub
- gnome-secrets

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.model-signing
- python313Packages.pykcs11
- python313Packages.kagglehub
- gnome-secrets
- python314Packages.pykcs11
- python314Packages.model-signing
- python314Packages.kagglehub

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.kagglehub
- python314Packages.kagglehub

  :white_check_mark: 4 packages built:

- python313Packages.model-signing
- python313Packages.pykcs11
- python314Packages.model-signing
- python314Packages.pykcs11
