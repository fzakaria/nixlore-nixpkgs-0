From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wasm-tools: 2.1.0 -> 2.2.0
Date: Tue, 24 Nov 2026 21:33:19 +0000
Message-ID: <592517.c7145083813@nixpkgs.nixlore.dev>
In-Reply-To: <592517@nixpkgs.nixlore.dev>
References: <592517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592517#issuecomment-7145083813
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592517`
Commit: [`b7134e21c925d3dd364afaf021768da5a8384d07`](https://github.com/NixOS/nixpkgs/commit/b7134e21c925d3dd364afaf021768da5a8384d07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7134e21c925d3dd364afaf021768da5a8384d07..pull/592517/head))
Merge: [`ce0ec9e2cc6c1764d3527516b7a86c2992d16f06`](https://github.com/NixOS/nixpkgs/commit/ce0ec9e2cc6c1764d3527516b7a86c2992d16f06)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45489237510/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x5aa9nbqh8p1b9sm1qfspns6z3azrn3s-python3.14-wasm-tools-2.2.0-dist \
  /nix/store/bznycsy0gv6pmgb4zpbgd51i07ix892j-python3.13-wasm-tools-2.2.0-dist \
  /nix/store/l9xbsh8x1qy63y65przcyqjxilx7bnwi-python3.13-wasm-tools-2.2.0 \
  /nix/store/bcdh6iz4i0qqdm47glh6d1dx3dh8pdci-python3.14-wasm-tools-2.2.0 \
  /nix/store/2ykwfg7vfhvw9v6as53dmc78x6r3lk54-blint-4.0.1-dist \
  /nix/store/jgx10q3mnd5mjfy90al0pdp8a1wvm2s7-blint-4.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yy5fpbchj47zxs0vjmg02qg6rg3svm35-python3.14-wasm-tools-2.2.0-dist \
  /nix/store/z8qpr0v22skz5ymik98xy6vabbkm88cm-blint-4.0.1-dist \
  /nix/store/cwq0p75wf9d94c1zvry37l0qr02jw78m-blint-4.0.1 \
  /nix/store/m02wapp28pp33n57dk5nclggi17k995m-python3.14-wasm-tools-2.2.0 \
  /nix/store/mdkb3hbwny5sny7133k120q5vficqiav-python3.13-wasm-tools-2.2.0 \
  /nix/store/4amav4471xlpxsqggn2v6iv3hm0nvyy6-python3.13-wasm-tools-2.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ywz3lwssrp3vgmya6fh33hc98gyl82r-python3.13-wasm-tools-2.2.0 \
  /nix/store/7xvvqgvbzm4v2r13absw7kya6r93y0cb-blint-4.0.1 \
  /nix/store/avgkn8bx0wfgv15klvvx6sf64icsnpd4-python3.13-wasm-tools-2.2.0-dist \
  /nix/store/j8rxcy335csabr1h0l2bdh3k6i6bp2v1-python3.14-wasm-tools-2.2.0-dist \
  /nix/store/wnhk20hb5h4jja8znv8y2d772i68mm72-blint-4.0.1-dist \
  /nix/store/wmbp63g0b079lgq1wwi06dks70hf50bs-python3.14-wasm-tools-2.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.wasm-tools
- python314Packages.wasm-tools
- blint

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.wasm-tools
- python314Packages.wasm-tools
- blint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- blint
- python313Packages.wasm-tools
- python314Packages.wasm-tools
