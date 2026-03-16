From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mapproxy:_5.1.1_=E2=86=92_6.0.1?=
Date: Mon, 16 Mar 2026 10:33:05 +0000
Message-ID: <499821.c4066685881@nixpkgs.nixlore.dev>
In-Reply-To: <499821@nixpkgs.nixlore.dev>
References: <499821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499821#issuecomment-4066685881
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499821`
Commit: [`630f4f2afe84b229d6bdbc3ba39458e998f34403`](https://github.com/NixOS/nixpkgs/commit/630f4f2afe84b229d6bdbc3ba39458e998f34403) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/630f4f2afe84b229d6bdbc3ba39458e998f34403..pull/499821/head))
Merge: [`50b4b1dcad4e0232a83fdecc62ba8c2b7dbce93b`](https://github.com/NixOS/nixpkgs/commit/50b4b1dcad4e0232a83fdecc62ba8c2b7dbce93b)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/23137214228

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499821-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/sqrcx3s800yqgs7kycaibkc4ccdfs67k-mapproxy-6.0.1 \
  /nix/store/98256692hjljk5ylfz7bvycidmq5qh2h-mapproxy-6.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499821-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/bbifw3bmw3v9h3ryln15fqbfzbdp3ylj-mapproxy-6.0.1 \
  /nix/store/vkkla7dgbk4kbyfqkg67ai5bb3r8x4k7-mapproxy-6.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499821-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/658jrnrnp2in1a6zc3np3s2b14mh4bq3-mapproxy-6.0.1 \
  /nix/store/mv8is1hxwd98fbwms7jvlvkx8m2vlcqd-mapproxy-6.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mapproxy
- mapproxy.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mapproxy
- mapproxy.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mapproxy
- mapproxy.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- mapproxy
- mapproxy.dist
