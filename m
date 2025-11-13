From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] obfs4: 0.4.0 -> 0.6.2, modernize, adopt
Date: Thu, 13 Nov 2025 16:17:36 +0000
Message-ID: <461290.c3528581341@nixpkgs.nixlore.dev>
In-Reply-To: <461290@nixpkgs.nixlore.dev>
References: <461290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461290#issuecomment-3528581341
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461290`
Commit: [`e208eb2f4d522e948f7ce24cf687f4ce2cd965ca`](https://github.com/NixOS/nixpkgs/commit/e208eb2f4d522e948f7ce24cf687f4ce2cd965ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e208eb2f4d522e948f7ce24cf687f4ce2cd965ca..pull/461290/head))
Merge: [`bbec7409411782ebbefdd21a97d50677c047dd97`](https://github.com/NixOS/nixpkgs/commit/bbec7409411782ebbefdd21a97d50677c047dd97)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19337849186

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461290-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c7dqmpmyqrnqpbv2x0b1iz4pm3hdh2p7-carburetor-5.1.1 \
  /nix/store/5lnpq1dd96bcdwx8ixad0yz87wk7n4j5-ivpn-service-3.14.34 \
  /nix/store/sxr1r8ix2lmnbdv1nbv9zs9139yx82b6-ivpn-ui-3.14.34 \
  /nix/store/wi5z4j3jgaak99nspi21gdr20hf0qlrj-obfs4-0.6.2 \
  /nix/store/1jan95haanr4wwp1aw1vz2csn63gqx9v-onionshare-2.6.3 \
  /nix/store/yb80pw4lqr7rn54qq2wnljqyll7d7xd1-onionshare-2.6.3-dist \
  /nix/store/5qjkkvw9m5bdvb5xcmxhj5iw8knqljsa-onionshare-cli-2.6.3 \
  /nix/store/j098gm97rgkghv287pm5vnm8maimvq6d-onionshare-cli-2.6.3-dist \
  /nix/store/pp4zih01mfhdbmdx6m6sqracjj1lj182-tractor-5.1.0 \
  /nix/store/mzzl5zvl65d2xwyyshsj9zh9qrhgn2b9-tractor-5.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461290-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g1hhnrqd468r99n2n97999cibcjcajhq-carburetor-5.1.1 \
  /nix/store/qfrdk2l2ifv1zbiv9sg9q7maxrbydv37-ivpn-service-3.14.34 \
  /nix/store/zf0mqvr5sjsis8mpjp9lkk9rfnsfk8jx-obfs4-0.6.2 \
  /nix/store/xfgp7i2dlf9frgvxjik3qrdsa7ilkb13-onionshare-cli-2.6.3 \
  /nix/store/mkfhy5c8iaj166y2pi6rlg4lybwv71z6-onionshare-2.6.3 \
  /nix/store/j9zj70sp379jiz8y1nysjk0h36dwvrsp-onionshare-2.6.3-dist \
  /nix/store/2ykj9kl5lypc7digb16v51vpzmh2y1h9-onionshare-cli-2.6.3-dist \
  /nix/store/m2kmzd21iaszmdlvf73prsm7nbmwnmpr-tractor-5.1.0 \
  /nix/store/zijy55arcgfbl988caw17nax3jpr8vig-tractor-5.1.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461290-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9x3wl909k5hgm8y221wv9cn7qwg8ffih-obfs4-0.6.2 \
  /nix/store/5c79a3xl6q3n50dssknszycwyh466702-onionshare-cli-2.6.3 \
  /nix/store/0ajbycan9jmbl6wm4kdplbrb4r8h866h-onionshare-cli-2.6.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461290-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g9rxsclmq70bkzwrs0szk6wy3sisa1y6-obfs4-0.6.2 \
  /nix/store/7g69ifd1ppnirafjpvzyr93q3c9a48ry-onionshare-cli-2.6.3 \
  /nix/store/nmspyw2f089ypg4r5cmnl231zpynip7n-onionshare-cli-2.6.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- carburetor
- ivpn-service
- ivpn-ui
- obfs4
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- tractor
- tractor.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- carburetor
- ivpn-service
- obfs4
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- tractor
- tractor.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- obfs4
- onionshare
- onionshare.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- obfs4
- onionshare
- onionshare.dist
