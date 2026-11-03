From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynndescent: 0.6.0 -> 0.7.0
Date: Tue, 03 Nov 2026 04:14:45 +0000
Message-ID: <582492.c6595287294@nixpkgs.nixlore.dev>
In-Reply-To: <582492@nixpkgs.nixlore.dev>
References: <582492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582492#issuecomment-6595287294
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582492`
Commit: [`9c76b52b5e4c0464d8b8b04973a287665e6a6e32`](https://github.com/NixOS/nixpkgs/commit/9c76b52b5e4c0464d8b8b04973a287665e6a6e32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c76b52b5e4c0464d8b8b04973a287665e6a6e32..pull/582492/head))
Merge: [`99bbae084729454045403e51a2a1ff34ed469f6f`](https://github.com/NixOS/nixpkgs/commit/99bbae084729454045403e51a2a1ff34ed469f6f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575209544/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cg0l917fanyms9w9l5xqgv90dxbm4vkm-python3.14-scikit-tda-1.1.1 \
  /nix/store/acnb6ncaxbq1xxx69v707xvw2xcf22wm-python3.13-pynndescent-0.7.0-dist \
  /nix/store/pdjz3rcvnlahn3b7j2vhzr3ryzjs8my4-python3.14-umap-learn-0.5.12 \
  /nix/store/fzjj8n9grx38146231ahnbr4izbh4rvg-python3.13-scanpy-1.12.5 \
  /nix/store/8qzhgbikfi036kqw09q8mmwkxg1ss26z-python3.13-scikit-tda-1.1.1 \
  /nix/store/h8zgyjcikksg97kxk693ch2qpq9g8rv3-python3.13-umap-learn-0.5.12-dist \
  /nix/store/1vng41pjdnnrhijvkqbwl0c5k3ndfj6c-python3.14-scanpy-1.12.5 \
  /nix/store/szbdz4zl42lz179m0s3s0n9g0qvxfr1a-python3.14-scanpy-1.12.5-dist \
  /nix/store/yq90isj26abdsqk9wcrf4l61gx3yqm0i-python3.13-umap-learn-0.5.12 \
  /nix/store/l3fx8ncwaxaw1mgf2l654mmswqvrr90s-python3.13-scikit-tda-1.1.1-dist \
  /nix/store/yip1yx7rksbmsikq42r4b9zcp3fvc52z-python3.13-pynndescent-0.7.0 \
  /nix/store/d6ra0z3dkb26b8cc3r1dpp11ggdpvvmz-python3.14-umap-learn-0.5.12-dist \
  /nix/store/kph0qk5j1mzvn30djvz7schzqiyzsc18-python3.13-scanpy-1.12.5-dist \
  /nix/store/6i3qbvqv9avn88k7wd89l8x2a73bj2y3-python3.14-scikit-tda-1.1.1-dist \
  /nix/store/s66ny8ikb59cprq0icfn9zx3w6hnlbak-python3.14-pynndescent-0.7.0 \
  /nix/store/2z5wklpmm23r48k3i8wxmfkvg6kjpdki-python3.14-pynndescent-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6fv0pwdqv74l22vwlfgdbv4kzxmkcl8k-python3.14-pynndescent-0.7.0 \
  /nix/store/bvfnm2774g4fdxwrrq4j6wk9c5b653w1-python3.14-scikit-tda-1.1.1-dist \
  /nix/store/58x8bx69kkvvsmbqz6md216ylfmsd7fh-python3.13-pynndescent-0.7.0-dist \
  /nix/store/q84l6kcbx4n395s6vn5wfv2b1c5dddsx-python3.14-umap-learn-0.5.12 \
  /nix/store/pvqaw9ia1lrmwfnsmcymwx1syq03ssjl-python3.14-umap-learn-0.5.12-dist \
  /nix/store/d4y5431aij42z2bvg9a19s3jgfsjxiqq-python3.14-pynndescent-0.7.0-dist \
  /nix/store/xhn0d7xkswcld8pcfi488fwrjj80y4fj-python3.13-pynndescent-0.7.0 \
  /nix/store/v2qvf4byic5crp6w0rfbhwzmcxp0b9hs-python3.13-scikit-tda-1.1.1 \
  /nix/store/sw8m0rk227vf1ah07i337cx5jfv33fg3-python3.13-umap-learn-0.5.12-dist \
  /nix/store/8js03vyak4kfizrcb9ir84d21wzmksd3-python3.14-scikit-tda-1.1.1 \
  /nix/store/0fbi6vvals04ihxxm00m1cdfijvpgs6b-python3.13-scikit-tda-1.1.1-dist \
  /nix/store/638h1rh5jfhmfcakyv8xpkhpcsybbahd-python3.13-umap-learn-0.5.12
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.pynndescent
- python313Packages.umap-learn
- python313Packages.scanpy
- python314Packages.pynndescent
- python314Packages.scanpy
- python314Packages.umap-learn
- python313Packages.scikit-tda
- python314Packages.scikit-tda

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.pynndescent
- python313Packages.scikit-tda
- python313Packages.umap-learn
- python314Packages.pynndescent
- python314Packages.scikit-tda
- python314Packages.umap-learn
