From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fast-build: 1.3.0 -> 1.4.0
Date: Thu, 26 Mar 2026 12:27:08 +0000
Message-ID: <501027.c4134277644@nixpkgs.nixlore.dev>
In-Reply-To: <501027@nixpkgs.nixlore.dev>
References: <501027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501027#issuecomment-4134277644
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501027`
Commit: [`87040a68a0c3884db118cc33e8b16e6ab2831285`](https://github.com/NixOS/nixpkgs/commit/87040a68a0c3884db118cc33e8b16e6ab2831285) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87040a68a0c3884db118cc33e8b16e6ab2831285..pull/501027/head))
Merge: [`d87c48353a00d4f7b6501779b8c78bd8ff1f3fba`](https://github.com/NixOS/nixpkgs/commit/d87c48353a00d4f7b6501779b8c78bd8ff1f3fba)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23591069454

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501027-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/jbx7d8s97hm9bijvmy076brpg1lrpxds-nix-fast-build-1.4.0 \
  /nix/store/knq18i1fv0xiz3n41ayp6h5kf0w591xq-nix-fast-build-1.4.0-dist \
  /nix/store/81j5yfyqj41gp57pnv3q4hvcdjx9rm7c-nix-fast-build-1.4.0 \
  /nix/store/dpihzr9d49v9j2ir9s38lfxk2capx2i6-nix-fast-build-1.4.0-dist \
  /nix/store/q3gqrins0khza1qy6b00sdi6037bbabw-nix-fast-build-1.4.0 \
  /nix/store/r6mdaamvl2lh60ivqvd3csvxan2903mh-nix-fast-build-1.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501027-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1d37m79zcmn38zwahhfz2hdj281a54g5-nix-fast-build-1.4.0 \
  /nix/store/9mpiwwk66vl169mdprppkci7vm6w415r-nix-fast-build-1.4.0-dist \
  /nix/store/j973c830a5d399dll4bzzw41fipr7jhx-nix-fast-build-1.4.0 \
  /nix/store/5fag0yz2yd2sglf74vhn08rg1l93p7iq-nix-fast-build-1.4.0-dist \
  /nix/store/nnd48dmjjqmd8gblkirkdfvh8ga44pyk-nix-fast-build-1.4.0 \
  /nix/store/8k85yv0hcq0qyr21jgxrnzwyvwizfgij-nix-fast-build-1.4.0-dist \
  /nix/store/9y49g6dqz3cv86wqdx3m4ys654ni451g-nix-fast-build-1.4.0 \
  /nix/store/m2sfzd37jbv55i0v6x1khgjfsszsx3db-nix-fast-build-1.4.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501027-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/m94p47z77wzjb1275ybmgi8zpbswxn55-nix-fast-build-1.4.0 \
  /nix/store/29vvi8jkhdy79h0mpas91a1flwqhndy1-nix-fast-build-1.4.0-dist \
  /nix/store/74qssvnr4g61jrg259vwswn14gn6cn37-nix-fast-build-1.4.0 \
  /nix/store/ylqw1hyz8h08la38q0c4yr955ihizk7y-nix-fast-build-1.4.0-dist \
  /nix/store/inbbydi56pxhh1dcv526c14hbzfk6x36-nix-fast-build-1.4.0 \
  /nix/store/ns8k0kwrrd68fk50alr7ap2sgjwsgd34-nix-fast-build-1.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501027-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/lkmgr46kwz0qs2vmwzkz344nvy2ci4zq-nix-fast-build-1.4.0 \
  /nix/store/cwmzqgp8q1n5ndc4ip276w0pd28472if-nix-fast-build-1.4.0-dist \
  /nix/store/g17l9xmab7qlm8wsxry8j6vwhn3jdzs1-nix-fast-build-1.4.0 \
  /nix/store/31y5p7kwq29il7jf345zkjb65xzxdf33-nix-fast-build-1.4.0-dist \
  /nix/store/gn9slyqpbwg9w0m732psmcwkp3dx8qnr-nix-fast-build-1.4.0 \
  /nix/store/ngzcffvh4zdjf0im2cgb7v5j3zs7m4ix-nix-fast-build-1.4.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist

  :white_check_mark: 6 packages built:

- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- nix-fast-build
- nix-fast-build.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- nix-fast-build
- nix-fast-build.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist

  :white_check_mark: 6 packages built:

- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- nix-fast-build
- nix-fast-build.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist

  :white_check_mark: 6 packages built:

- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- nix-fast-build
- nix-fast-build.dist
