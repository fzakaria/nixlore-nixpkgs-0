From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc: 1.30.9 -> 2.6.0
Date: Sat, 07 Nov 2026 11:53:19 +0000
Message-ID: <558661.c6706595232@nixpkgs.nixlore.dev>
In-Reply-To: <558661@nixpkgs.nixlore.dev>
References: <558661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558661#issuecomment-6706595232
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 558661`
Commit: [`2715bcd68f50031403ed2d237c7eb09d6aaa6e81`](https://github.com/NixOS/nixpkgs/commit/2715bcd68f50031403ed2d237c7eb09d6aaa6e81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2715bcd68f50031403ed2d237c7eb09d6aaa6e81..pull/558661/head))
Merge: [`551c1f2e9405fdda906d2bfb5cbc192089f92195`](https://github.com/NixOS/nixpkgs/commit/551c1f2e9405fdda906d2bfb5cbc192089f92195)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42368610965/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cwvwbzijccwdpwxp8y1hh746nn6070mg-syslog-ng-4.12.0 \
  /nix/store/p9s426iq2983p8rd7m4i0m9ahbwxwjqq-open5gs-2.8.0 \
  /nix/store/gkvp56ila011mwxm6vxbikbcimpp10m4-collectd-5.12.0 \
  /nix/store/npw55sffk3vaxpqfzm6vn1b7ca5lria2-mongoc-2.5.8 \
  /nix/store/53amq990bhdd27jvbm644dvdxlvhg78r-syslog-ng-4.12.0-man \
  /nix/store/n2y9vsvg0zq82l3spfh1br2nr71krvav-rsyslog-8.2610.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1gz94d8n42wjp8y1drwsklgsl4gnnr3g-rsyslog-8.2610.0 \
  /nix/store/syx0nzsr8fc2nr8rni4621j9cv2j3bbd-collectd-5.12.0 \
  /nix/store/9yqykipr3hlafrc4lp027918kx6m0vap-syslog-ng-4.12.0-man \
  /nix/store/7wi16n6qr17ayg522yacfd8smyamxdhs-mongoc-2.5.8 \
  /nix/store/lkadhfdpfbaz9ynmk5br9bnxdzd79pq9-open5gs-2.8.0 \
  /nix/store/scfns9rs940wqspdwwjk3542apqqm05y-syslog-ng-4.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/75jf6yxlc79gwgw1srdlni2yvn5q6ks7-mongoc-2.5.8
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- mongocxx
- libmongocrypt
- n8n
- polymake

  :white_check_mark: 5 packages built:

- mongoc
- open5gs
- collectd
- syslogng
- rsyslog

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- mongocxx
- libmongocrypt
- n8n
- polymake

  :white_check_mark: 5 packages built:

- mongoc
- open5gs
- collectd
- rsyslog
- syslogng

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- libmongocrypt
- mongocxx
- n8n
- open5gs

  :white_check_mark: 1 package built:

- mongoc
