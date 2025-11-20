From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-25.05] obfs4: 0.4.0 -> 0.6.2, modernize, adopt
Date: Thu, 20 Nov 2025 18:47:51 +0000
Message-ID: <463509.c3559550387@nixpkgs.nixlore.dev>
In-Reply-To: <463509@nixpkgs.nixlore.dev>
References: <463509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463509#issuecomment-3559550387
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463509`
Commit: [`ed62db67488b26ed78eb12e10f3ce9417918ae29`](https://github.com/NixOS/nixpkgs/commit/ed62db67488b26ed78eb12e10f3ce9417918ae29) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed62db67488b26ed78eb12e10f3ce9417918ae29..pull/463509/head))
Merge: [`a6cd42e17edfc7ccfccb782d321c93e36c65e6d9`](https://github.com/NixOS/nixpkgs/commit/a6cd42e17edfc7ccfccb782d321c93e36c65e6d9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19546585664

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463509-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n3ghjvqx2hb8iwv1202ws11wmvalrwmg-carburetor-5.0.0 \
  /nix/store/grc8icrx2wmyclcz9jkv52ahmiybjscy-ivpn-service-3.14.29 \
  /nix/store/ifx0rcfdz24xz3iw3j5bn22w109w2qdv-ivpn-ui-3.14.29 \
  /nix/store/19z7l7nmznw3nnbp8ak19dc0zvfzjb15-obfs4-0.6.2 \
  /nix/store/g7ka1cnbf48jadybf0mhqzypqxqi0fa0-onionshare-2.6.2 \
  /nix/store/w148kdkllip7cbyqq8cwzdnwmg56dplq-onionshare-2.6.2-dist \
  /nix/store/dxx6x9y8bw36i4hkk9m526w3s16nl2cv-onionshare-cli-2.6.2 \
  /nix/store/5kbirb8s7f1igw0a30zx826wyb408vaw-onionshare-cli-2.6.2-dist \
  /nix/store/84cqqzjb0yz9dm8ysfmfpnan7gs9c698-tractor-5.0.0 \
  /nix/store/yzb2arwql3v7p9xsggw0s10ngkwhy8qp-tractor-5.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463509-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sig38h6ikqxcpczk1591lipnkdwdwcrx-carburetor-5.0.0 \
  /nix/store/808y3g9qv47vxabbw7z23s3jssdp3k57-ivpn-service-3.14.29 \
  /nix/store/47n3pfnxi7g6hdcaka7pfgrby866ff2s-obfs4-0.6.2 \
  /nix/store/h52b8i3cjry1vsqaz05dnkwqjmmkiawr-onionshare-cli-2.6.2 \
  /nix/store/f47darw1sclxpgp228a95y8rpabfkb1v-onionshare-2.6.2 \
  /nix/store/kfvrdibn0wcf0ck20f0wyrrhqvg770qk-onionshare-2.6.2-dist \
  /nix/store/34kkwhk4vqc2mbi9qlk2kc46sznpi1j5-onionshare-cli-2.6.2-dist \
  /nix/store/84dsvm19b38crgb0987rc80a4as4sf11-tractor-5.0.0 \
  /nix/store/i1l5i2rwl83m7jxsa4j3mfi2asiw09hj-tractor-5.0.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463509-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bmyky28lwis61sf6xhxmjv8cl3p6wyid-obfs4-0.6.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463509-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gki78agkqy82m1rq1agrdisymi4qa11i-obfs4-0.6.2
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

  :x: 2 packages still failing to build (also failed on release-25.05):

- onionshare
- onionshare.dist

  :white_check_mark: 1 package built:

- obfs4

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages still failing to build (also failed on release-25.05):

- onionshare
- onionshare.dist

  :white_check_mark: 1 package built:

- obfs4
