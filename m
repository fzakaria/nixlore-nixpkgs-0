From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.multiaddr: 0.0.11 -> 0.2.0
Date: Sun, 25 Oct 2026 05:26:49 +0000
Message-ID: <544025.c6393907659@nixpkgs.nixlore.dev>
In-Reply-To: <544025@nixpkgs.nixlore.dev>
References: <544025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544025#issuecomment-6393907659
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 544025 --eval local`
Commit: [`ddea021c67c923b8fa52f3f14ddc7a1cca7692a8`](https://github.com/NixOS/nixpkgs/commit/ddea021c67c923b8fa52f3f14ddc7a1cca7692a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddea021c67c923b8fa52f3f14ddc7a1cca7692a8..pull/544025/head))
Merge: [`69222d6790fab1e87806a9e5a71b7fcc403ebf6a`](https://github.com/NixOS/nixpkgs/commit/69222d6790fab1e87806a9e5a71b7fcc403ebf6a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40164432979/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mwp8bp7lmds31w4bki9v74q45gzj6psd-python3.13-ipfshttpclient-0.8.0a2 \
  /nix/store/n83zadk4lcy922hzv1vgybbn4km7qrw7-python3.13-multiaddr-0.2.0 \
  /nix/store/cgivqvyzj4xnf71pq7hn66xl6q738gy6-python3.14-ipfshttpclient-0.8.0a2-dist \
  /nix/store/byli1q615z2c7qgyjs9gvbs60ayrm5b2-python3.14-multiaddr-0.2.0-dist \
  /nix/store/kv7gnkyj40x9yxbjskd8h64y8xnxnvp3-python3.14-multiaddr-0.2.0 \
  /nix/store/3gijcz4s21vfbmmwfyk0pygcxlx4dx18-python3.13-ipfshttpclient-0.8.0a2-dist \
  /nix/store/k6c1nr8wwj7qxgz8vn3zxf3wj2lpvrax-python3.14-ipfshttpclient-0.8.0a2 \
  /nix/store/1ymnalsqxbih73b3p3bdp8rvggv2090k-python3.13-multiaddr-0.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h2a8qmrb8k6gs86v3mwbcd3cvjgabaxm-python3.13-ipfshttpclient-0.8.0a2-dist \
  /nix/store/sbx7l7j68hmr9nsnxid6j58mrb32a94m-python3.14-multiaddr-0.2.0-dist \
  /nix/store/cn55aynbmcif5dl1fm70hhaca12swzi2-python3.13-multiaddr-0.2.0 \
  /nix/store/mrpqyg05ll7zhpn15hgd8bydhdcg74vn-python3.14-ipfshttpclient-0.8.0a2 \
  /nix/store/grjl8b1fwv9mybqbd3jycr5c474lqfkf-python3.13-multiaddr-0.2.0-dist \
  /nix/store/g2bc4aplf9hv76f7cab2vbij6y4alvy3-python3.14-multiaddr-0.2.0 \
  /nix/store/ppnb1yj9b1cx97awh878ricnky15l4ds-python3.14-ipfshttpclient-0.8.0a2-dist \
  /nix/store/hj6s2n8isjkd21dk155xplrds77a2dcl-python3.13-ipfshttpclient-0.8.0a2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/23ax3j5w17rhcwflvc9y8c0b7z76cd8c-python3.14-ipfshttpclient-0.8.0a2 \
  /nix/store/rvg5rgpa8dng9rih027plzx9wa02nb1c-python3.13-ipfshttpclient-0.8.0a2 \
  /nix/store/42h0s9y4sh8q11prcnmw4q0qmpni4qzz-python3.14-multiaddr-0.2.0 \
  /nix/store/yr1bh9hr3q0d2ja46vx31fcl181nyfgp-python3.13-ipfshttpclient-0.8.0a2-dist \
  /nix/store/d1bzsy9z7z8paa2v1gmil28brl6dvlw2-python3.13-multiaddr-0.2.0 \
  /nix/store/bvw8ianrha8kcal60byrnqbd8h5q0rwh-python3.14-multiaddr-0.2.0-dist \
  /nix/store/w8naid9p6j2h22qm24l5jpk7l9a11ga4-python3.13-multiaddr-0.2.0-dist \
  /nix/store/0vg4ak0v9bznpahk0a7fgn8fk0iz2q0z-python3.14-ipfshttpclient-0.8.0a2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.multiaddr
- python313Packages.ipfshttpclient
- python314Packages.ipfshttpclient
- python314Packages.multiaddr

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.ipfshttpclient
- python314Packages.multiaddr
- python313Packages.multiaddr
- python313Packages.ipfshttpclient

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.ipfshttpclient
- python313Packages.multiaddr
- python314Packages.ipfshttpclient
- python314Packages.multiaddr
