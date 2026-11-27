From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pappl: 1.4.12 -> 1.4.13
Date: Fri, 27 Nov 2026 22:28:17 +0000
Message-ID: <594274.c7229354723@nixpkgs.nixlore.dev>
In-Reply-To: <594274@nixpkgs.nixlore.dev>
References: <594274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594274#issuecomment-7229354723
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594274`
Commit: [`ce8e6e393eda183b0da5946a89684bad9a32875a`](https://github.com/NixOS/nixpkgs/commit/ce8e6e393eda183b0da5946a89684bad9a32875a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce8e6e393eda183b0da5946a89684bad9a32875a..pull/594274/head))
Merge: [`2d232ad4ce5fd6f79da2493dcde566bace5ac6fd`](https://github.com/NixOS/nixpkgs/commit/2d232ad4ce5fd6f79da2493dcde566bace5ac6fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076613493/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3475mk8wnv5yx9yj0igi32s70rpy3k6-lprint-1.4.0 \
  /nix/store/4hwsw5ky26sw7wxcvk4mqk0qcfwglyqz-lprint-1.4.0-dev \
  /nix/store/yjrf54v32p7fdjnnhi2jchzjxnfgn3g5-pappl-1.4.13 \
  /nix/store/gxmp7zrmpb7sddl7kvi001v892q5daml-pappl-1.4.13-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3aphfq219fkpiyjhanhibczq9xb4h6zj-lprint-1.4.0-dev \
  /nix/store/wxjsqrwlljpylvm523q886cdqibwbq6a-pappl-1.4.13-dev \
  /nix/store/yxshnn8im3bdl6xqr856vlcg3aij6wcg-lprint-1.4.0 \
  /nix/store/7rqz7wr9algl39mc1z7nrq511pjl6i0y-pappl-1.4.13
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pappl
- lprint

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pappl
- lprint
