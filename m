From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-authentication-azure: 1.18.0 -> 1.19.0
Date: Thu, 03 Dec 2026 00:56:27 +0000
Message-ID: <596724.c7363767051@nixpkgs.nixlore.dev>
In-Reply-To: <596724@nixpkgs.nixlore.dev>
References: <596724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596724#issuecomment-7363767051
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 596724`
Commit: [`df3a11d6d7417a08cb82ed371c5fe2ab5f72d256`](https://github.com/NixOS/nixpkgs/commit/df3a11d6d7417a08cb82ed371c5fe2ab5f72d256) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df3a11d6d7417a08cb82ed371c5fe2ab5f72d256..pull/596724/head))
Merge: [`6f33b619e872ce7d2f8250a770cefda36748a208`](https://github.com/NixOS/nixpkgs/commit/6f33b619e872ce7d2f8250a770cefda36748a208)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47000495112/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/76aj1p92l6k0a4fcxqi8lvj8bxn20jb7-python3.14-parsedmarc-11.0.4 \
  /nix/store/gl3bs9wyn6zhirjmwvpa2vx60097n9vx-python3.13-msgraph-core-1.5.3 \
  /nix/store/k0bnz6bcz56wxcw69i7pg1gbfi59bz97-scoutsuite-5.14.0 \
  /nix/store/rqb8pbf3hfdykl0llhszp951i710pr5d-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/6gj0a02s6bhvjw39vahqkkqrswyy1dbw-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/pvl5ba5bzjrjphmml2959k75ynnxmljb-python3.13-microsoft-kiota-authentication-azure-1.19.0 \
  /nix/store/irjkhl5shmbpdiq2g6pb50l92xx9cyqc-python3.14-parsedmarc-11.0.4 \
  /nix/store/115bl3cj4zb7mjlk2d0nxrljqgbaid7z-prowler-5.53.0-dist \
  /nix/store/73s3rcldzscmklw0qbwg4z4b8sjdlm8z-prowler-5.53.0 \
  /nix/store/4k2iws4smy81rjyw6p3zir0cblybnjvq-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/y5nyk64cqg79xqax5vhmbq8wqfqpy2zx-python3.14-mailsuite-2.3.7-dist \
  /nix/store/kic5k8rl8w5cwdgmi5p7y5fpwbvf33z8-python3.14-msgraph-sdk-1.66.0-dist \
  /nix/store/7c8rhwjh60flm57xpasrjkqvi7ybw1hp-scoutsuite-5.14.0-dist \
  /nix/store/siz1wwx9nnh295l042hx6a616rb97nz0-python3.13-msgraph-sdk-1.66.0 \
  /nix/store/3jyy7457lmjhpm9f74c0al9a97rvnysk-python3.13-mailsuite-2.3.7-dist \
  /nix/store/f8xxswrxrk9rajzmb2wgnfkb7qlmgbxm-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/1l5kjag94f5hr95acd3yy1ghbrvfk9rj-python3.13-microsoft-kiota-authentication-azure-1.19.0-dist \
  /nix/store/xkirpd417yw9fp069076il3l9y79zh1v-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/pzqs2bwvs5lf7817ac39ilc9rk7q3ix5-python3.13-parsedmarc-11.0.4 \
  /nix/store/yhkm5fmdk7nxmq6j1adnpiv4g51jvp1x-python3.13-mailsuite-2.3.7 \
  /nix/store/k99x3sk1abnyis8yk14ix8vrjk5iqbax-python3.14-microsoft-kiota-authentication-azure-1.19.0-dist \
  /nix/store/qi1wck70shw2601irh29p6m2qzmxf1fc-python3.14-microsoft-kiota-authentication-azure-1.19.0 \
  /nix/store/7mv76gw5q9slq4qw0336nsc8308059dk-python3.14-mailsuite-2.3.7 \
  /nix/store/7xzd8q02g9va6pdmaqdfg9r6wm0d2hv5-python3.14-msgraph-core-1.5.3 \
  /nix/store/sqiw63ikn7cim90dx895k5mz7g7kcgx6-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/p9ss4wagvpgfdsa3z4d6ag47bac5sl6g-python3.13-msgraph-sdk-1.66.0-dist \
  /nix/store/ndydfrz14cahnqcnlhvyfw1kg8649qy7-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/rg19dry5jv6dh617kx0x28kbdi83q7sw-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/nk1kha22rsrpfw8i1rxhlldv4bgs3rm6-python3.14-msgraph-sdk-1.66.0
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cartography

  :white_check_mark: 13 packages built:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-authentication-azure
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-authentication-azure
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite
