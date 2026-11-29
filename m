From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfs4: enable structuredAttrs
Date: Sun, 29 Nov 2026 23:29:07 +0000
Message-ID: <595276.c7264495246@nixpkgs.nixlore.dev>
In-Reply-To: <595276@nixpkgs.nixlore.dev>
References: <595276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595276#issuecomment-7264495246
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 595276 --tests`
Commit: [`d0c8750ccd84a0e3eadc3d8dbf4cd2f6d2cf5687`](https://github.com/NixOS/nixpkgs/commit/d0c8750ccd84a0e3eadc3d8dbf4cd2f6d2cf5687) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0c8750ccd84a0e3eadc3d8dbf4cd2f6d2cf5687..pull/595276/head))
Merge: [`1842d21964bc6a85d3ae0b0837ef0f9734ddf0bb`](https://github.com/NixOS/nixpkgs/commit/1842d21964bc6a85d3ae0b0837ef0f9734ddf0bb)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46322945308/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7blb1ir6fhaalvbswgf8f3lrrgpdlf78-z-library-desktop-3.2.1 \
  /nix/store/64jks0vzhzy6qrp5dbwivggkn4c7klw9-onionshare-cli-2.7.3 \
  /nix/store/285zm6c8l4zx2vgw41wzm09yyjdakns5-onionshare-2.7.3 \
  /nix/store/z8k9m606br3k8aqa54hnqxlzy17ylg8c-obfs4-0.10.0 \
  /nix/store/vx83c5yrid07wzci2jj1m9612wvzjydf-onionshare-2.7.3-dist \
  /nix/store/b9lw0gz9lhflzkjx8m4dy98r4w9gwqhv-tractor-5.2.0-dist \
  /nix/store/pb4ab1c1j5jm7yzz934h7ngk76y9h5gc-ivpn-service-3.16.1 \
  /nix/store/r0lnpacdimyknprc2pb8kxilrm4fawyc-carburetor-5.1.1 \
  /nix/store/g1sjll7sv4yzsnrp32vi051najj1w77x-onionshare-cli-2.7.3-dist \
  /nix/store/4ld31a2hid1xbjc70zg664z2rwwkl2il-ivpn-ui-3.16.1 \
  /nix/store/ph4drhnqx459wkplbzbpsn9cxfzynp2j-tractor-5.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ddilf0armk00h1w383b89g20awppj883-tractor-5.2.0-dist \
  /nix/store/y3754z1bcsm4fiaf1qrj8nsbvld67hfh-obfs4-0.10.0 \
  /nix/store/im7s9iczx8633wi9pxlkxmpi976l225n-carburetor-5.1.1 \
  /nix/store/pb22ksph9i3bgwj2xxnm2418w3nsj86s-onionshare-2.7.3-dist \
  /nix/store/15v74dpglr8wampjmzfv3ljhc37g9nf2-onionshare-2.7.3 \
  /nix/store/ykhrx070y76hi11mn71kcxq1lrzg6qi8-z-library-desktop-3.2.1 \
  /nix/store/r5nl7b3pya3yxfahdsq815v8mylk088j-ivpn-service-3.16.1 \
  /nix/store/knvrf52iyim85srfvykk37xfibbii6nv-tractor-5.2.0 \
  /nix/store/jd9y33l0wh320if86bmkvnbvng49hd94-onionshare-cli-2.7.3-dist \
  /nix/store/mfg2vi0z6xz96rf64zg2nqw7lq8vi8sa-onionshare-cli-2.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7gzk0mjmq6qwdyrxdv7v6bbxfnb05jpk-onionshare-cli-2.7.3-dist \
  /nix/store/z9v46mvqpi4d2hgawqg3pnnn6by1cp97-onionshare-cli-2.7.3 \
  /nix/store/z3arfhcpqrjyp4k9zj2d11ic9fqhk3p9-obfs4-0.10.0
```
---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- ivpn-service
- obfs4
- onionshare
- ivpn-ui
- carburetor
- tractor
- onionshare-gui (onionshare.tests.onionshare-gui)
- z-library-desktop

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- obfs4
- ivpn-service
- onionshare
- carburetor
- tractor
- onionshare-gui (onionshare.tests.onionshare-gui)
- z-library-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- onionshare.tests.onionshare-gui
:white_check_mark: 2 packages built:

- obfs4
- onionshare
