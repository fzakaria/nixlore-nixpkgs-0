From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] obfs4: 0.8.1 -> 0.9.0
Date: Fri, 23 Oct 2026 14:31:25 +0000
Message-ID: <577894.c6367300070@nixpkgs.nixlore.dev>
In-Reply-To: <577894@nixpkgs.nixlore.dev>
References: <577894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577894#issuecomment-6367300070
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`378ad17`](https://github.com/Defelo/nixpkgs-review-gha/commit/378ad1712f446612811cfc50993139ee5c9bf10e))

Command: `nixpkgs-review pr 577894 --tests`
Commit: [`470a9794e031483025e1e7bc6e8b9f6af8d3bae3`](https://github.com/NixOS/nixpkgs/commit/470a9794e031483025e1e7bc6e8b9f6af8d3bae3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/470a9794e031483025e1e7bc6e8b9f6af8d3bae3..pull/577894/head))
Merge: [`7194b186b64c26e0c6e3d7ac8f154a59a38776aa`](https://github.com/NixOS/nixpkgs/commit/7194b186b64c26e0c6e3d7ac8f154a59a38776aa)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39969228586/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v5qwi84iq4w93impnki0vg7v8pj1hwzc-onionshare-2.6.4-dist \
  /nix/store/5ns6aaz2c877i9815h67zan72h34gn4f-ivpn-ui-3.16.1 \
  /nix/store/sj67140wfclb83kklg2169dir68jm3wn-tractor-5.1.0-dist \
  /nix/store/lgr3jmc5c5m54rrzz99i5c4visr4d7r8-onionshare-cli-2.6.4-dist \
  /nix/store/1nah88612j6lpwh7mgabfv9w2al4lrv4-onionshare-2.6.4 \
  /nix/store/74np5gbchrkkw310c8rw69frk59p4fz5-ivpn-service-3.16.1 \
  /nix/store/661c3njcb9rgci17lg3pvsxsvr99z00h-carburetor-5.1.1 \
  /nix/store/8wv21406srcqp8nxhllbnh7bjnn4qzaw-onionshare-cli-2.6.4 \
  /nix/store/kfvg6chbkvhfvvrz7clx9kv85l7cgiyw-obfs4-0.9.0 \
  /nix/store/bma9wjn2mp0cd6dix995ravnd63c0b6j-tractor-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wwni0cim1gdahq066rv7d67a5rp68vij-onionshare-2.6.4-dist \
  /nix/store/cjafjdawvb079lmkz6npd9id8rkry9xv-onionshare-cli-2.6.4-dist \
  /nix/store/mpb7lnzfwqsilxy46gyqaildfdvm0654-obfs4-0.9.0 \
  /nix/store/pbr3y1xwa0snqfb4xsci5kwwjghlyssw-ivpn-service-3.16.1 \
  /nix/store/f8ww541szgyvax1khiijgc82rmhrwwvl-onionshare-2.6.4 \
  /nix/store/wxwkn7pzzysx3qg2lywc22l4ffmky2p8-tractor-5.1.0 \
  /nix/store/sn8cxv0w45fnshn1pb4gcwr7ahg1mxbq-carburetor-5.1.1 \
  /nix/store/bs1n7g2lqmy53gl425czg4a849jlrzwh-onionshare-cli-2.6.4 \
  /nix/store/x388gg2ypsc9nhvr9cy0kyzfz9qpzglc-tractor-5.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n6c7g4vva4h1xddpmqkx3fbxzqgp5yxi-obfs4-0.9.0
```
---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- ivpn-service
- obfs4
- onionshare
- carburetor
- onionshare-gui (onionshare.tests.onionshare-gui)
- tractor
- ivpn-ui

---
### `aarch64-linux`
:white_check_mark: 6 packages built:

- obfs4
- ivpn-service
- onionshare
- carburetor
- tractor
- onionshare-gui (onionshare.tests.onionshare-gui)

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- onionshare.tests.onionshare-gui
:x: 1 package failed to build:

- onionshare
:white_check_mark: 1 package built:

- obfs4
