From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 11.4.2 -> 11.4.3
Date: Thu, 22 Oct 2026 07:14:59 +0000
Message-ID: <569029.c6335041809@nixpkgs.nixlore.dev>
In-Reply-To: <569029@nixpkgs.nixlore.dev>
References: <569029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569029#issuecomment-6335041809
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569029`
Commit: [`b3b6f2b7b3a378b218a119960a4d1fe68779dc8a`](https://github.com/NixOS/nixpkgs/commit/b3b6f2b7b3a378b218a119960a4d1fe68779dc8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3b6f2b7b3a378b218a119960a4d1fe68779dc8a..pull/569029/head))
Merge: [`05ca898d8221ecfc4d888d27edd9ba9cd3e61db7`](https://github.com/NixOS/nixpkgs/commit/05ca898d8221ecfc4d888d27edd9ba9cd3e61db7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39626863345/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z56z6qch61j40qc5n9096glc6rb9qfyi-geant4-11.4.3 \
  /nix/store/213agrvsnsw3xmdixzc211j0kid8ax5i-geant4-11.4.3 \
  /nix/store/2qny2kqd5v1rxaqqy1b990p4c4fnpzkr-geant4-11.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/23hzqv6gc0v8xss9yhxlh1d33wn2jfzb-geant4-11.4.3 \
  /nix/store/gnwpx9abq0m4ns72fwmri73mi25q3abb-geant4-11.4.3 \
  /nix/store/fdkpr2dbkjzsiqf3fbk8xhbq3n1bz5r1-geant4-11.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mflxljrda1sck2zg7qjnny86w6xfmiv1-geant4-11.4.3 \
  /nix/store/vkcp2r9k1zf0qpq1l3w2q3rbw6hzaqwh-geant4-11.4.3 \
  /nix/store/xbs4cm241v4m180y272173y83mmgvwxg-geant4-11.4.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- geant4
- python314Packages.geant4
- python313Packages.geant4

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- geant4
- python313Packages.geant4
- python314Packages.geant4

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- geant4
- python313Packages.geant4
- python314Packages.geant4
