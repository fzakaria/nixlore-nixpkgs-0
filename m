From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] incus-lts: 7.0.2 -> 7.0.2-unstable-2026-11-27
Date: Fri, 27 Nov 2026 10:44:33 +0000
Message-ID: <594056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594056
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that the 20 previous fixes are all mentioned.

Fixes: GHSA-23fc-ggg4-5r2r (Moderate)
Fixes: GHSA-25w7-6vhq-9xqg
Fixes: GHSA-28m6-7v43-rr8m (Critical)
Fixes: GHSA-37v2-35hc-m379 (High)
Fixes: GHSA-3c9p-936j-gv99 (Moderate)
Fixes: GHSA-3jgx-fpg2-x499 (Moderate)
Fixes: GHSA-42x8-664j-84w8 (Critical)
Fixes: GHSA-4375-qwr5-8vjj (Critical)
Fixes: GHSA-44g3-g988-46rg (High)
Fixes: GHSA-48vp-j46r-q79m (High)
Fixes: GHSA-4j59-4pqh-f3qm (High)
Fixes: GHSA-537m-jhcr-hxmm (Moderate)
Fixes: GHSA-5jh2-v77p-jr6q
Fixes: GHSA-5pf7-5wqc-rp52 (High)
Fixes: GHSA-63p9-v6jg-fvvp (High)
Fixes: GHSA-6g98-m9m8-cggj (High)
Fixes: GHSA-7643-2vqq-56p3 (Moderate)
Fixes: GHSA-8553-6xmq-7g3g (High)
Fixes: GHSA-8m9x-vx2q-7f9q (High)
Fixes: GHSA-92jx-73cc-wf5v (Moderate)
Fixes: GHSA-992p-fqxp-43w6 (Critical)
Fixes: GHSA-9m5m-cr24-m367 (Critical)
Fixes: GHSA-9pvj-5r2h-r873 (Moderate)
Fixes: GHSA-chhj-pwx6-9cx3 (Moderate)
Fixes: GHSA-cm79-v2v8-5grh (Critical)
Fixes: GHSA-cp5w-98j2-x2hv (High)
Fixes: GHSA-cwm9-v375-rgvv (Moderate)
Fixes: GHSA-cxqx-x785-5926 (Moderate)
Fixes: GHSA-f5f6-6x9q-gh3f
Fixes: GHSA-f886-r3x9-fp2r
Fixes: GHSA-fg2p-r659-c4q8 (Critical)
Fixes: GHSA-gg58-ppxh-6h48 (High)
Fixes: GHSA-hfwr-h8hx-pw2g
Fixes: GHSA-hm9p-jjr8-3jp8 (Critical)
Fixes: GHSA-hw96-p258-g4jg (Critical)
Fixes: GHSA-j5qp-xv8h-whfp (High)
Fixes: GHSA-m976-4gjw-7vhp
Fixes: GHSA-mmh3-jfjc-6vc2 (Critical)
Fixes: GHSA-p8fx-6xxm-25wh (High)
Fixes: GHSA-r69f-pwfc-cwrr (High)
Fixes: GHSA-r69q-f272-2qmr (Moderate)
Fixes: GHSA-v855-hxm9-5pwg (Moderate)
Fixes: GHSA-wgg4-rrw6-c64w (High)
Fixes: GHSA-whqq-3g5w-5p5w (High)
Fixes: GHSA-wm96-rxh7-f5w2 (High)
Fixes: GHSA-xw8w-vwh3-9w5v (Critical)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594056
base-commit: 70c24b884b32fb58991f2f3d7c784c94b8ad19d0
