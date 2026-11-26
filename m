From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pubnub: 10.8.1 -> 10.9.1
Date: Thu, 26 Nov 2026 02:39:34 +0000
Message-ID: <593090.c7181004053@nixpkgs.nixlore.dev>
In-Reply-To: <593090@nixpkgs.nixlore.dev>
References: <593090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593090#issuecomment-7181004053
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593090`
Commit: [`2b1fdd12d34d61dc0a5034db285ed9af74ce97eb`](https://github.com/NixOS/nixpkgs/commit/2b1fdd12d34d61dc0a5034db285ed9af74ce97eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b1fdd12d34d61dc0a5034db285ed9af74ce97eb..pull/593090/head))
Merge: [`bedfd3ced8eb80b4ac8a113108c4b83a447a25c2`](https://github.com/NixOS/nixpkgs/commit/bedfd3ced8eb80b4ac8a113108c4b83a447a25c2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45742882913/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phrj210xyarlm6hfj0sbrpj8m9j4k1qr-python3.13-pubnub-10.9.1-dist \
  /nix/store/pq9qhryxn7gnqy8qghxjgsclw17y7k2i-python3.13-pubnubsub-handler-1.0.9-dist \
  /nix/store/9gpgwkc4h2ja41izs3l12mn9zwf2vg4g-python3.13-pubnub-10.9.1 \
  /nix/store/kspzjf4pkfzc7lh9jb4bpiwzkgg9gaa4-python3.14-pubnub-10.9.1 \
  /nix/store/nsvp4jsw6i84czbqqgkvs9zhi86z8jy6-python3.13-pubnubsub-handler-1.0.9 \
  /nix/store/x4k359ngjprwy3p5w05w7msmghgjsm17-python3.14-pubnubsub-handler-1.0.9-dist \
  /nix/store/bh7xdravv9mmixxdwyhd711pnxns9gv7-python3.14-pubnubsub-handler-1.0.9 \
  /nix/store/phys442q7jwz7654h8zg1kjfsbcpc5i4-python3.14-pubnub-10.9.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zxpg9jasv2ph93209dfwgar7mvrsghg5-python3.14-pubnub-10.9.1-dist \
  /nix/store/jrsf9ixrjayn5rhvk7ynbywwdmcwm3j2-python3.14-pubnubsub-handler-1.0.9-dist \
  /nix/store/bggd6l3pns3i9f7lzv5mlnh4xdi5c841-python3.13-pubnubsub-handler-1.0.9-dist \
  /nix/store/0ryghz2zncb1hw9bf387r534x2v47yv8-python3.13-pubnubsub-handler-1.0.9 \
  /nix/store/1nn3w69d3gziagv6j3bvylby4fgvka6m-python3.13-pubnub-10.9.1 \
  /nix/store/g36jvzppy94nyv8gy360b98rxdvy0k2b-python3.14-pubnubsub-handler-1.0.9 \
  /nix/store/v73561dml1ypaw9nxzri269pqbkvz2z5-python3.14-pubnub-10.9.1 \
  /nix/store/m9zj3kf1j9kmcnwrkq4c63qnnvhak5yj-python3.13-pubnub-10.9.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6p6d7lbwv2rnhfj1j658kc4b8as5kkcp-python3.13-pubnubsub-handler-1.0.9-dist \
  /nix/store/n94sqd6h8fsn20y7n4j61l2j9rv2qfsk-python3.13-pubnub-10.9.1 \
  /nix/store/7gs2wi7arwnqq3fymv27g7yvzf7pqdsy-python3.13-pubnub-10.9.1-dist \
  /nix/store/51pgrs75xlwldrvgq4p1bwigrkmb8sg6-python3.13-pubnubsub-handler-1.0.9
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pubnub
- python313Packages.pubnubsub-handler
- python314Packages.pubnub
- python314Packages.pubnubsub-handler

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pubnub
- python313Packages.pubnubsub-handler
- python314Packages.pubnub
- python314Packages.pubnubsub-handler

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python314Packages.pubnub
- python314Packages.pubnubsub-handler

  :white_check_mark: 2 packages built:

- python313Packages.pubnub
- python313Packages.pubnubsub-handler
