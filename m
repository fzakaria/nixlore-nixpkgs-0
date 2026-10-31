From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lambda-term: 3.3.3 -> 3.4.1
Date: Sat, 31 Oct 2026 09:55:09 +0000
Message-ID: <507225.c6541933083@nixpkgs.nixlore.dev>
In-Reply-To: <507225@nixpkgs.nixlore.dev>
References: <507225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507225#issuecomment-6541933083
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 507225`
Commit: [`103622fa19180014bbf871f39973bd67403fceea`](https://github.com/NixOS/nixpkgs/commit/103622fa19180014bbf871f39973bd67403fceea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/103622fa19180014bbf871f39973bd67403fceea..pull/507225/head))
Merge: [`f8dcd888304612cab160b1845d60aa76bd88914b`](https://github.com/NixOS/nixpkgs/commit/f8dcd888304612cab160b1845d60aa76bd88914b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41181860246/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/czywjp0gjzzgb8wj71k5chbl2wk5vxir-infer-1.3.0 \
  /nix/store/z4xkwnqf1sgnaigy1pj6lj550y7nkwpy-python3.13-bap-1.3.1 \
  /nix/store/v0kf8agcns7kqagclrl2g624wdnyn5z7-ocaml5.5.1-rtop-3.18.0 \
  /nix/store/ygq0f49biiffqqg3phzp687mf8wrnill-ocaml5.5.1-utop-2.17.0 \
  /nix/store/784skgaxmprf2zdrvfk1c2cq8f0sri3z-python3.13-bap-1.3.1-dist \
  /nix/store/nk7ibcncyyvr3qql9qfr0fh9lfp3lq0c-python3.14-bap-1.3.1-dist \
  /nix/store/kpzwwqjyiv244m6852qvswqw8dwk1whk-ocaml5.5.1-lambda-term-3.4.1 \
  /nix/store/2zbgfdka3jiv3lpqb9fa6qghwxd1lch6-ocaml5.5.1-ocp-browser-1.4.1 \
  /nix/store/6dp7jda3n29ynzsxvbpijcxadig4wb7a-python3.14-bap-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4y7m0syxpfvf7fwd5v9ly2s5gjxamcpz-ocaml5.5.1-ocp-browser-1.4.1 \
  /nix/store/2w74xqqar9g8rbbrlzps9qw1i5g6vcj2-python3.13-bap-1.3.1-dist \
  /nix/store/frgyckjrsxwa63jw97l1siprb5mw9mgk-ocaml5.5.1-utop-2.17.0 \
  /nix/store/ys0cxpcqk3qp7xkirr7c7pyp142bvc4l-ocaml5.5.1-rtop-3.18.0 \
  /nix/store/8awgf8mdm5156xvh41z63w1gkvk0xs0a-infer-1.3.0 \
  /nix/store/dl0dk058w7giqs28dyy6cgvqqnyl87yg-python3.14-bap-1.3.1-dist \
  /nix/store/lkxrrvrhvm7dbrrlgn51qcc9fjq72k8y-python3.14-bap-1.3.1 \
  /nix/store/5zirjx6gk2d271z90sw02g2cnjx0pxkh-ocaml5.5.1-lambda-term-3.4.1 \
  /nix/store/vm5x5cxmm65adhc4wxr8wbgaybvwx5dd-python3.13-bap-1.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lww0im9w984m58njgah900rwqga3a3sx-python3.13-bap-1.3.1 \
  /nix/store/42yq0cqvgrqbjp5zw59hva670241ki3h-python3.14-bap-1.3.1 \
  /nix/store/b5jardirqbspb6ysf7v8pzwhbgaqk9p9-ocaml5.5.1-ocp-browser-1.4.1 \
  /nix/store/r691kbsyzj332qlp9bjvrwxdh0azgl03-python3.14-bap-1.3.1-dist \
  /nix/store/sidglmv8air9rrkh7p5mfm5kzxm8cxpm-ocaml5.5.1-utop-2.17.0 \
  /nix/store/a3hfcx64y5iw0lw8nxh01ns8zbz0r4z9-ocaml5.5.1-rtop-3.18.0 \
  /nix/store/nzfaq7vhwvais6ihn596vyp8vvbzvqqs-ocaml5.5.1-lambda-term-3.4.1 \
  /nix/store/rl37pd25jfgizmqa1andf5d4f2s8n7ni-python3.13-bap-1.3.1-dist
```
---
### `x86_64-linux`

  :fast_forward: 15 packages marked as broken and skipped:

- coccinelle
- cvehound
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_xanmod_latest.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_xanmod_stable.drbd
- linuxKernel.packages.linux_zen.drbd
- linuxPackages_latest.drbd
- linuxPackages_xanmod_stable.drbd
- linuxPackages_xanmod_latest.drbd
- linuxPackages_zen.drbd
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

  :fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_7_1.drbd

  :white_check_mark: 7 packages built:

- ocamlPackages.lambda-term (ocamlPackages_latest.lambda-term)
- ocamlPackages.ocp-browser (ocamlPackages_latest.ocp-browser)
- ocamlPackages.utop (ocamlPackages_latest.utop)
- rtop (ocamlPackages.rtop)
- python313Packages.bap
- python314Packages.bap
- infer

---
### `aarch64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- coccinelle
- cvehound
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxPackages_latest.drbd
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

  :fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_7_1.drbd

  :white_check_mark: 7 packages built:

- ocamlPackages.lambda-term (ocamlPackages_latest.lambda-term)
- rtop (ocamlPackages.rtop)
- ocamlPackages.utop (ocamlPackages_latest.utop)
- ocamlPackages.ocp-browser (ocamlPackages_latest.ocp-browser)
- python314Packages.bap
- python313Packages.bap
- infer

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 6 packages marked as broken and skipped:

- coccinelle
- cvehound
- infer
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

  :white_check_mark: 6 packages built:

- ocamlPackages.lambda-term (ocamlPackages_latest.lambda-term)
- ocamlPackages.ocp-browser (ocamlPackages_latest.ocp-browser)
- rtop (ocamlPackages.rtop)
- ocamlPackages.utop (ocamlPackages_latest.utop)
- python313Packages.bap
- python314Packages.bap
