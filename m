From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sigima: 1.1.6 -> 1.2.0
Date: Thu, 17 Sep 2026 04:27:06 +0000
Message-ID: <555290.c5708523244@nixpkgs.nixlore.dev>
In-Reply-To: <555290@nixpkgs.nixlore.dev>
References: <555290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555290#issuecomment-5708523244
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 555290`
Commit: [`62f2ee91d2f34251f57c09dc609ce60d75aff221`](https://github.com/NixOS/nixpkgs/commit/62f2ee91d2f34251f57c09dc609ce60d75aff221) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62f2ee91d2f34251f57c09dc609ce60d75aff221..pull/555290/head))
Merge: [`200cfc309ed246359b7c1e7979021acfc80b4cc8`](https://github.com/NixOS/nixpkgs/commit/200cfc309ed246359b7c1e7979021acfc80b4cc8)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/35181486152/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/n62qqz0v6ir1jfrbjz44ngfhi5bir7ql-python3.14-datalab-platform-1.2.2 \
  /nix/store/8s13lx6id9w6qblqsgdzjr9s9rm36bdl-python3.13-sigima-1.2.0-dist \
  /nix/store/h9qrja4zjvwl2m1dl47pdr43pxil3ra0-python3.14-sigima-1.2.0 \
  /nix/store/d4ymr4xwxf6y98rwxdvwf1zzsgaanfaz-python3.13-sigima-1.2.0 \
  /nix/store/dnrpdan3pl51ib9kbjc3yz33prmasl61-python3.14-sigima-1.2.0-dist \
  /nix/store/hbh9skg8fgqb27936pwvnd541arhnf1q-python3.14-datalab-platform-1.2.2-dist \
  /nix/store/1347y481612rh8am5l7l1cc99mhg4d79-python3.14-datalab-platform-1.2.2-dist \
  /nix/store/gsyrhqkcqq3xhridp7q6mw7fxxg0qpg0-python3.13-datalab-platform-1.2.2 \
  /nix/store/f6ily2xr76ci0dhwnyac2pv0v3n5d62x-python3.14-datalab-platform-1.2.2 \
  /nix/store/d931nh0z1p5rizsik31343m04msqf63r-python3.13-datalab-platform-1.2.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/1ysv7n4hrmkh05lfd3ayjbj5ypfpbpni-python3.14-datalab-platform-1.2.2 \
  /nix/store/xigzim062vx2iv1zfzv51nv0n7nc99k9-python3.14-datalab-platform-1.2.2-dist \
  /nix/store/wf4nvs0bvlvrb734xgwws52ypgvp3lf7-python3.14-datalab-platform-1.2.2 \
  /nix/store/hs90di1pnpymaa8rdxzkzza27jfanb6k-python3.13-datalab-platform-1.2.2 \
  /nix/store/bq4v43cij06q3kh9n3bqi9h1qycxllws-python3.14-sigima-1.2.0 \
  /nix/store/vxm5w3czf5q7svzyv75ya4xp3d4ga45l-python3.13-sigima-1.2.0-dist \
  /nix/store/hmgp31nqrryp2h9zscqkp4qwa5pxni1f-python3.13-datalab-platform-1.2.2-dist \
  /nix/store/jbdkwx02qsnwlkh1wqc1gaf00q1sxp7n-python3.14-sigima-1.2.0-dist \
  /nix/store/kqbs6l8p6bgpfl4qjwyspnjr7jb9h6bh-python3.13-sigima-1.2.0 \
  /nix/store/wyiclbv8v2s26lfcvmir87idq76ps9lh-python3.14-datalab-platform-1.2.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.sigima
- python313Packages.datalab-platform
- python314Packages.sigima
- datalab
- python314Packages.datalab-platform

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- datalab
- python314Packages.datalab-platform
- python314Packages.sigima
- python313Packages.sigima
- python313Packages.datalab-platform

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- datalab
- python313Packages.datalab-platform
- python313Packages.sigima
- python314Packages.datalab-platform
- python314Packages.sigima
