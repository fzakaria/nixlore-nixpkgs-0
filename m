From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gt: 0-unstable-2022-05-08 -> 0-unstable-2025-06-26, libusbgx: 0-unstable-2021-10-31 -> 0.3.0
Date: Tue, 20 Oct 2026 04:02:35 +0000
Message-ID: <453965.c6283082682@nixpkgs.nixlore.dev>
In-Reply-To: <453965@nixpkgs.nixlore.dev>
References: <453965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453965#issuecomment-6283082682
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 453965`
Commit: [`d4aaffbe41a16944e21867b1541caec24203be1a`](https://github.com/NixOS/nixpkgs/commit/d4aaffbe41a16944e21867b1541caec24203be1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4aaffbe41a16944e21867b1541caec24203be1a..pull/453965/head))
Merge: [`3058a02bd175251e77e017cb215cb3a05b1d95d8`](https://github.com/NixOS/nixpkgs/commit/3058a02bd175251e77e017cb215cb3a05b1d95d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39366148854/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lzkkhimqzdm5gf3ni4wkdpxjh9zz3h0d-gt-0-unstable-2025-06-26 \
  /nix/store/hn6lvp5pqgyldmc7988c57hqg0zgl7yr-stratovirt-2.4.0 \
  /nix/store/kna0h3ap9mzq00ypqfkxig18zv639ll4-libusbgx-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a8klplmbc2pjhj31hb16i8qcb27m9vs4-libusbgx-0.3.0 \
  /nix/store/j9gq9vpi93kjr8adm31f04481khy26xf-stratovirt-2.4.0 \
  /nix/store/4z5mv6j15lrkkw8m4w4yjzahasyvfqyc-gt-0-unstable-2025-06-26
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libusbgx
- gt
- stratovirt

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libusbgx
- gt
- stratovirt

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
