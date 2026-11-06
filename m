From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_h2o:_2.3.0-rolling-2026-10-27_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-11-05?=
Date: Fri, 06 Nov 2026 00:24:24 +0000
Message-ID: <580353.c6673168034@nixpkgs.nixlore.dev>
In-Reply-To: <580353@nixpkgs.nixlore.dev>
References: <580353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580353#issuecomment-6673168034
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 580353`
Commit: [`09e2cddbf9cb952ab926bf134d515e64d51db52d`](https://github.com/NixOS/nixpkgs/commit/09e2cddbf9cb952ab926bf134d515e64d51db52d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09e2cddbf9cb952ab926bf134d515e64d51db52d..pull/580353/head))
Merge: [`f1ac95d97ffd049ef9d23a198f4f84293da1870d`](https://github.com/NixOS/nixpkgs/commit/f1ac95d97ffd049ef9d23a198f4f84293da1870d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42136076066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hsgc25ad2pn8pdxyxiabls1j5m4xyiah-h2o-2.3.0-rolling-2026-11-05-man \
  /nix/store/sl3n7qbmmdh1wh501i0nbrl183wpj7k5-h2o-2.3.0-rolling-2026-11-05 \
  /nix/store/0ppvb062v775bi57x716cqykb535af2k-h2o-2.3.0-rolling-2026-11-05-lib \
  /nix/store/3ar7k3vml46dnnvblnxadqq2ynd09i24-h2o-2.3.0-rolling-2026-11-05-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l2j1wz5346kw40j8ivlkrzvihdskydjh-h2o-2.3.0-rolling-2026-11-05-dev \
  /nix/store/8lijxrfl2p51bgch9mli23hqyw7wpbf0-h2o-2.3.0-rolling-2026-11-05 \
  /nix/store/irfr6nh6x5ffadyvdlwz0if5af8ghkvm-h2o-2.3.0-rolling-2026-11-05-man \
  /nix/store/q8kfd2vrrja6fpb7h89v2nnw68iyr4pq-h2o-2.3.0-rolling-2026-11-05-lib
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- h2o

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- h2o

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
