From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rioxarray: disable failing test_indexing test
Date: Thu, 15 Jan 2026 10:06:46 +0000
Message-ID: <480310.c3753931878@nixpkgs.nixlore.dev>
In-Reply-To: <480310@nixpkgs.nixlore.dev>
References: <480310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480310#issuecomment-3753931878
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480310`
Commit: [`9f29ae48fda75a49269cb077f619206a8ef10a56`](https://github.com/NixOS/nixpkgs/commit/9f29ae48fda75a49269cb077f619206a8ef10a56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f29ae48fda75a49269cb077f619206a8ef10a56..pull/480310/head))
Merge: [`6071bab119840c1d4c7c43d1f5776971229eea1e`](https://github.com/NixOS/nixpkgs/commit/6071bab119840c1d4c7c43d1f5776971229eea1e)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/21026403830

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480310-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/m6v9bqvhszxgp9a7vs4q2iz7mhf1fxsk-python3.13-rioxarray-0.20.0 \
  /nix/store/plyp6sjrxq6rrgsppmxdn097nzbj5sd4-python3.13-rioxarray-0.20.0-dist \
  /nix/store/kyij3vz0d24fcqv2jvn8sw4x0c7p5a6v-python3.14-rioxarray-0.20.0 \
  /nix/store/8cknjys6l2ry0v1j2arm8jmywdap0jwx-python3.14-rioxarray-0.20.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480310-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/mx6k4dnycviymjavjvmps7vwsrf8jhhb-python3.13-rioxarray-0.20.0 \
  /nix/store/292wrkwmsb0jp53gna2iq8m6hlbp7ask-python3.13-rioxarray-0.20.0-dist \
  /nix/store/iapfbd4i31w9khh4y7yxiiby3bah9yp5-python3.14-rioxarray-0.20.0 \
  /nix/store/q2bs3yn5fk61hrzbd4pyz56ilmcj5dp6-python3.14-rioxarray-0.20.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480310-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/x74wmcgjwlqspc7mj5hkcv6a8lvzxbzh-python3.13-rioxarray-0.20.0 \
  /nix/store/0p52dhp914hw1iyx3d4kda5znkmmwpqg-python3.13-rioxarray-0.20.0-dist \
  /nix/store/yhcw1131gy6ia4hg5ni1va0clgm7r6cx-python3.14-rioxarray-0.20.0 \
  /nix/store/hmj3wmi8ziss9bqzlkbmrinplsskhzzv-python3.14-rioxarray-0.20.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
