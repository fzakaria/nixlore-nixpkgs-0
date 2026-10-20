From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fast-build: fix makeWrapperArgs for __structuredAttrs
Date: Tue, 20 Oct 2026 03:14:48 +0000
Message-ID: <576207.c6282487881@nixpkgs.nixlore.dev>
In-Reply-To: <576207@nixpkgs.nixlore.dev>
References: <576207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576207#issuecomment-6282487881
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 576207`
Commit: [`40233445120e487e0ba673cb0739c394b4df64e1`](https://github.com/NixOS/nixpkgs/commit/40233445120e487e0ba673cb0739c394b4df64e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40233445120e487e0ba673cb0739c394b4df64e1..pull/576207/head))
Merge: [`d3342c1429201020cf74071152fadc55f8586d5e`](https://github.com/NixOS/nixpkgs/commit/d3342c1429201020cf74071152fadc55f8586d5e)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/39361329958/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/d5da0zf900h00s2abag0v6fji2lyzdlj-nix-fast-build-2.0.4-dist \
  /nix/store/4wqfxwlbpfc86xsfyx84x2mxcvl5w7zv-nix-fast-build-2.0.4-dist \
  /nix/store/727dvasfc7qj1barn3j3mawcfwmjydia-nix-fast-build-2.0.4 \
  /nix/store/xvd9iihs77yqq35wz1264f9pka0zbhnv-nix-fast-build-2.0.4-dist \
  /nix/store/lmikb9jnf1jablmzz8dmxzfs7wppa7jb-nix-fast-build-2.0.4 \
  /nix/store/10xcyhc86x78kp6qkvf7l8w962dyqy8m-nix-fast-build-2.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/4la3cn47x3a4ig7xcfzkrgxa3cpi1lv6-nix-fast-build-2.0.4 \
  /nix/store/mji2zzi6y4fcch49hkzdph0yfma7mh7f-nix-fast-build-2.0.4 \
  /nix/store/sqmabk6y00ndzsk5cwsw7nslym5h0xqq-nix-fast-build-2.0.4-dist \
  /nix/store/p1jcmllv35zga27min2mxkyb5z1m3zxs-nix-fast-build-2.0.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/g1zskjnadkzbz69vnvmdcff1a4fil5rw-nix-fast-build-2.0.4-dist \
  /nix/store/293l2qifsq9q6ngd5z5mz5hahlqsny9p-nix-fast-build-2.0.4 \
  /nix/store/8n5n3rmw34nzig5s693py18cxl320c2b-nix-fast-build-2.0.4-dist \
  /nix/store/klzf9d8j97dfnichx2gy8qk3j10n6cv0-nix-fast-build-2.0.4-dist \
  /nix/store/r6g8r3kvdxbhph6xpiz9x7cch7vwbva0-nix-fast-build-2.0.4 \
  /nix/store/nijvc6div2c47cw5jzrb38gb59kv4hyd-nix-fast-build-2.0.4
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- lixPackageSets.git.nix-fast-build

  :white_check_mark: 3 packages built:

- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.lix_2_96.nix-fast-build
- nix-fast-build

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- lixPackageSets.git.nix-fast-build
- lixPackageSets.lix_2_96.nix-fast-build

  :white_check_mark: 2 packages built:

- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- nix-fast-build

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- lixPackageSets.git.nix-fast-build

  :white_check_mark: 3 packages built:

- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.lix_2_96.nix-fast-build
- nix-fast-build
