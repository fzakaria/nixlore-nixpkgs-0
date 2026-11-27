From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hgvs: 1.5.7 -> 2.0.0a0
Date: Fri, 27 Nov 2026 05:25:07 +0000
Message-ID: <593532.c7210617883@nixpkgs.nixlore.dev>
In-Reply-To: <593532@nixpkgs.nixlore.dev>
References: <593532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593532#issuecomment-7210617883
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593532`
Commit: [`c6520954c2610a42804499eb94817dad1728fb9d`](https://github.com/NixOS/nixpkgs/commit/c6520954c2610a42804499eb94817dad1728fb9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6520954c2610a42804499eb94817dad1728fb9d..pull/593532/head))
Merge: [`997636e5d943ab77ffa49d8f7a3d680e1a840c1d`](https://github.com/NixOS/nixpkgs/commit/997636e5d943ab77ffa49d8f7a3d680e1a840c1d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45945020252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qlv213rgx1bsyfb3fgbrayzh87vp2ckd-python3.14-ga4gh.vrs-2.3.3 \
  /nix/store/clg0j5p12mvxjkz5s31ywhfl4y1nigyf-python3.14-hgvs-2.0.0a0-dist \
  /nix/store/z0ph9wy4w25vdsz8q9xlhh9bw44cv39l-python3.13-hgvs-2.0.0a0 \
  /nix/store/gl7xsiriw6x5azlpb2yf2n1cvwbrq1py-python3.13-ga4gh.vrs-2.3.3 \
  /nix/store/cyn1hzjdfjizn41sk5b0shy85qc8fjyz-python3.13-ga4gh.vrs-2.3.3-dist \
  /nix/store/3kr3fzd301i4h6ysgfsxggjrqrp2fm78-python3.14-ga4gh.vrs-2.3.3-dist \
  /nix/store/gz6dkl2qwk4hckby76vvri4x2jqw4y4v-python3.14-hgvs-2.0.0a0 \
  /nix/store/mrvp4v35g0hyvrymvj9n82jfg0pl7lx8-python3.13-hgvs-2.0.0a0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w0bl85p6w6fhds23sdpkcvnymbcz9nky-python3.14-hgvs-2.0.0a0 \
  /nix/store/v18yalvf5gbkn6lxbxc2yjnf45hf65wb-python3.13-ga4gh.vrs-2.3.3-dist \
  /nix/store/vv3gy0yrrns34qnvh81ckv6ckz2qwm4l-python3.13-ga4gh.vrs-2.3.3 \
  /nix/store/5fz9l6jb79mc157nyynp6920ppvqc5jk-python3.14-ga4gh.vrs-2.3.3 \
  /nix/store/i47b7rf28gv7anj38n6285q98cs9g0aw-python3.14-ga4gh.vrs-2.3.3-dist \
  /nix/store/dg2ychf08vm6aaksk8qjzs476xlfwxjw-python3.13-hgvs-2.0.0a0 \
  /nix/store/z2vr6jcwjcw385dl22lkfkl5qm3z5nhj-python3.14-hgvs-2.0.0a0-dist \
  /nix/store/jil8rkhxn9ldxx8hxpj5qz3cs16dfyna-python3.13-hgvs-2.0.0a0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9slsggmzygyznqq37qabdic5z2xnrwyj-python3.13-hgvs-2.0.0a0-dist \
  /nix/store/ilqkgl4ckimvz10mp036yrcmx55pdfzh-python3.14-ga4gh.vrs-2.3.3 \
  /nix/store/faav1g1ldpy3607k36m0ffj80q9dyr9d-python3.14-hgvs-2.0.0a0-dist \
  /nix/store/ckgzg1lda75i5cdfwcl62p80k7zczmhk-python3.13-ga4gh.vrs-2.3.3-dist \
  /nix/store/qqlbgywdkgmh3ky6hfv0znk5qbf2qk22-python3.13-hgvs-2.0.0a0 \
  /nix/store/9fymiymnfi78mld9gkxgzdbbjm611q4r-python3.13-ga4gh.vrs-2.3.3 \
  /nix/store/kn0ijz9dxj2lkv4jbxfs3gn64wgjxm6m-python3.14-hgvs-2.0.0a0 \
  /nix/store/h4sp3wzbc8xq69iryk84zwa40wg2jr31-python3.14-ga4gh.vrs-2.3.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.ga4gh
- python314Packages.hgvs
- python313Packages.ga4gh
- python313Packages.hgvs

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.hgvs
- python313Packages.ga4gh
- python314Packages.ga4gh
- python314Packages.hgvs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.ga4gh
- python313Packages.hgvs
- python314Packages.ga4gh
- python314Packages.hgvs
