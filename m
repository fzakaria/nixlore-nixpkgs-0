From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chickenEggs.{fuse,isaac,mdh,xlib}: fix build with gcc15
Date: Mon, 30 Mar 2026 21:37:23 +0000
Message-ID: <504810.c4158336788@nixpkgs.nixlore.dev>
In-Reply-To: <504810@nixpkgs.nixlore.dev>
References: <504810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504810#issuecomment-4158336788
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504810`
Commit: [`31d3d7ef0bcb04752a07330ce5939fffd86d11a9`](https://github.com/NixOS/nixpkgs/commit/31d3d7ef0bcb04752a07330ce5939fffd86d11a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31d3d7ef0bcb04752a07330ce5939fffd86d11a9..pull/504810/head))
Merge: [`15e95d43a1c01efe7f0317f6715a2896ee1f07f2`](https://github.com/NixOS/nixpkgs/commit/15e95d43a1c01efe7f0317f6715a2896ee1f07f2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23768653585

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504810-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vdsz8cl1mz5pg1443p24bzgyakwqdlz0-chicken-ezd-2020.01.26 \
  /nix/store/pwyi7qfnbh7prah8s87ykcp40phnazjx-chicken-fuse-0.1.1 \
  /nix/store/wkja3xzbh7lzik8id083qiw5sywv8s8c-chicken-isaac-1.0.0 \
  /nix/store/s5kc8x15j9ffxy72q3rzk0khb2mr170m-chicken-mdh-0.3 \
  /nix/store/54qmn764rjifxf2xiz19bcj9hg75n76j-chicken-scheme2c-compatibility-1.8 \
  /nix/store/q53pim7i65xq3lb1r9hdlsfd38rrsy2j-chicken-xlib-1.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504810-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l0spwf6bymqsm7rq1b5n5kysziym9gdb-chicken-ezd-2020.01.26 \
  /nix/store/l0rkja0dgry2qj7mhs1fcwhrhirf52b0-chicken-fuse-0.1.1 \
  /nix/store/ckwvls2x43zq7wmaxnhld5ppmvq0n2hs-chicken-isaac-1.0.0 \
  /nix/store/vqk5sm2m8c0p4lpr0fpm44i1hv4xniz1-chicken-mdh-0.3 \
  /nix/store/19hzha3dn5rc5r34v0i5pqnn3dk0b0j6-chicken-scheme2c-compatibility-1.8 \
  /nix/store/ildi9qmlap10255bgnj9jiacw5z889nm-chicken-xlib-1.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504810-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vw5piap2xgihsp892lwll96snya20k2k-chicken-ezd-2020.01.26 \
  /nix/store/s89gn2ksm5svhnqlbindlphd4i41vyvb-chicken-fuse-0.1.1 \
  /nix/store/1ha2dli2g0y6zc09zavrxpz129n2kd4m-chicken-isaac-1.0.0 \
  /nix/store/6srcrcy666d30g2zbrdg889zxiq54yw2-chicken-mdh-0.3 \
  /nix/store/55wbdizg6dmpnfkvinim975afcr2f8kd-chicken-scheme2c-compatibility-1.8 \
  /nix/store/k5lv57ymw2cgp3yqnwxgls2njl3fj2d6-chicken-xlib-1.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504810-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dy47v2604q2pcy7kpl94602ljwrj065p-chicken-ezd-2020.01.26 \
  /nix/store/ijjd83sv9hlmqb1pnijdwg7kcqm3spcd-chicken-fuse-0.1.1 \
  /nix/store/6lrp6sjl9bfn89n8qp0kb2j24hcn0944-chicken-isaac-1.0.0 \
  /nix/store/mydrl4lirq70z79m7pgpdsd4mxzn4vwp-chicken-mdh-0.3 \
  /nix/store/d7976m4a7cj815d866vqsllz86bvirlw-chicken-scheme2c-compatibility-1.8 \
  /nix/store/s9yy4smx1nx47iis0hhb7npkmimv1am4-chicken-xlib-1.4
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- chickenPackages_5.chickenEggs.ezd
- chickenPackages_5.chickenEggs.fuse
- chickenPackages_5.chickenEggs.isaac
- chickenPackages_5.chickenEggs.mdh
- chickenPackages_5.chickenEggs.scheme2c-compatibility
- chickenPackages_5.chickenEggs.xlib

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- chickenPackages_5.chickenEggs.ezd
- chickenPackages_5.chickenEggs.fuse
- chickenPackages_5.chickenEggs.isaac
- chickenPackages_5.chickenEggs.mdh
- chickenPackages_5.chickenEggs.scheme2c-compatibility
- chickenPackages_5.chickenEggs.xlib

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- chickenPackages_5.chickenEggs.ezd
- chickenPackages_5.chickenEggs.fuse
- chickenPackages_5.chickenEggs.isaac
- chickenPackages_5.chickenEggs.mdh
- chickenPackages_5.chickenEggs.scheme2c-compatibility
- chickenPackages_5.chickenEggs.xlib

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- chickenPackages_5.chickenEggs.ezd
- chickenPackages_5.chickenEggs.fuse
- chickenPackages_5.chickenEggs.isaac
- chickenPackages_5.chickenEggs.mdh
- chickenPackages_5.chickenEggs.scheme2c-compatibility
- chickenPackages_5.chickenEggs.xlib
