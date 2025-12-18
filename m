From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mesa / steam
Date: Thu, 18 Dec 2025 15:21:04 +0000
Message-ID: <472077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472077
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Updating the `flake.lock` and rebuilding the configuration

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
I cannot find the relevand hydra build. Mismatch of naming in local log and Hydra search machine
```

### Additional context

Probelem arrives after the following changes:
```diff
diff --git a/flake.lock b/flake.lock
index 2e55aae..367e0cf 100644
--- a/flake.lock
+++ b/flake.lock
@@ -74,17 +74,17 @@
     "base16-fish": {
       "flake": false,
       "locked": {
-        "lastModified": 1754405784,
-        "narHash": "sha256-l9xHIy+85FN+bEo6yquq2IjD1rSg9fjfjpyGP1W8YXo=",
+        "lastModified": 1765809053,
+        "narHash": "sha256-XCUQLoLfBJ8saWms2HCIj4NEN+xNsWBlU1NrEPcQG4s=",
         "owner": "tomyun",
         "repo": "base16-fish",
-        "rev": "23ae20a0093dca0d7b39d76ba2401af0ccf9c561",
+        "rev": "86cbea4dca62e08fb7fd83a70e96472f92574782",
         "type": "github"
       },
       "original": {
         "owner": "tomyun",
         "repo": "base16-fish",
-        "rev": "23ae20a0093dca0d7b39d76ba2401af0ccf9c561",
+        "rev": "86cbea4dca62e08fb7fd83a70e96472f92574782",
         "type": "github"
       }
     },
@@ -133,11 +133,11 @@
         ]
       },
       "locked": {
-        "lastModified": 1765884132,
-        "narHash": "sha256-CCcfi7SjuWvVLd54gnmdgBtEXNTM/eiPOACfwNxIC7s=",
+        "lastModified": 1765893949,
+        "narHash": "sha256-5wn3/cMZ6cQ7BHaoTkeDiMxgjZUV/8FPGplCJ/P6Idc=",
         "owner": "nix-community",
         "repo": "buildbot-nix",
-        "rev": "12a99b4ff037eebfa5f1dc283c92c422b7a12bfe",
+        "rev": "39896cb5a1a6ad52d1feb6634913087e11059454",
         "type": "github"
       },
       "original": {
@@ -153,11 +153,11 @@
         ]
       },
       "locked": {
-        "lastModified": 1765572109,
-        "narHash": "sha256-PM8pkQKu18xtgRDwS7DbVMqzWvaeJHsMWCBhJbBzZHo=",
+        "lastModified": 1765998250,
+        "narHash": "sha256-TbcV1+NR3w8g/HZv4iUT9FLMyL7yrGxanPUbIM4YEJA=",
         "owner": "charmbracelet",
         "repo": "nur",
-        "rev": "f6bdf52fe02bb350d34614ba4efd216d0d0ed754",
+        "rev": "9a5ca78df9d3b25127d8dd63d6e3f067a82fdea9",
         "type": "github"
       },
       "original": {
@@ -481,11 +481,11 @@
         ]
       },
       "locked": {
-        "lastModified": 1765464257,
-        "narHash": "sha256-dixPWKiHzh80PtD0aLuxYNQ0xP+843dfXG/yM3OzaYQ=",
+        "lastModified": 1765911976,
+        "narHash": "sha256-t3T/xm8zstHRLx+pIHxVpQTiySbKqcQbK+r+01XVKc0=",
         "owner": "cachix",
         "repo": "git-hooks.nix",
-        "rev": "09e45f2598e1a8499c3594fe11ec2943f34fe509",
+        "rev": "b68b780b69702a090c8bb1b973bab13756cc7a27",
         "type": "github"
       },
       "original": {
@@ -603,11 +603,11 @@
         ]
       },
       "locked": {
-        "lastModified": 1765859973,
-        "narHash": "sha256-LN5O0h9GSgcDE/sz4+sLS3CbQALru1x4lh9hrxpeHwI=",
+        "lastModified": 1765979862,
+        "narHash": "sha256-/r9/1KamvbHJx6I40H4HsSXnEcBAkj46ZwibhBx9kg0=",
         "owner": "nix-community",
         "repo": "home-manager",
-        "rev": "7df150f0d3857cf68dae443813b27acfb201b2d8",
+        "rev": "d3135ab747fd9dac250ffb90b4a7e80634eacbe9",
         "type": "github"
       },
       "original": {
@@ -624,11 +624,11 @@
         ]
       },
       "locked": {
-        "lastModified": 1765860045,
-        "narHash": "sha256-7Lxp/PfOy4h3QIDtmWG/EgycaswqRSkDX4DGtet14NE=",
+        "lastModified": 1765980955,
+        "narHash": "sha256-rB45jv4uwC90vM9UZ70plfvY/2Kdygs+zlQ07dGQFk4=",
         "owner": "nix-community",
         "repo": "home-manager",
-        "rev": "09de9577d47d8bffb11c449b6a3d24e32ac16c99",
+        "rev": "89c9508bbe9b40d36b3dc206c2483ef176f15173",
         "type": "github"
       },
       "original": {
@@ -714,11 +714,11 @@
         "xdph": "xdph"
       },
       "locked": {
-        "lastModified": 1765837153,
-        "narHash": "sha256-FLJNXQLl/qL2LSCwW493eOSja4IxfR0wAF/0KnwXZS4=",
+        "lastModified": 1765999585,
+        "narHash": "sha256-xMaGK7XS02/Ttno5kUTda7tMV38tMHD/ZJj9sYjfd+o=",
         "owner": "hyprwm",
         "repo": "Hyprland",
-        "rev": "6e09eb2e6cc1744687f158f2a576de844be59f4e",
+        "rev": "f88deb928a0f7dc02f427473f8c29e8f2bed14a3",
         "type": "github"
       },
       "original": {
@@ -1160,11 +1160,11 @@
     },
     "nixpkgs": {
       "locked": {
-        "lastModified": 1765885528,
-        "narHash": "sha256-ma8IaLC1SByKeD1DRP7TXYVp/hRB4w6jfVBMn14IA6U=",
+        "lastModified": 1766061150,
+        "narHash": "sha256-2wDBXf6VgiiJrDuw0H4WXfxu5nPgkqZhY86a36O/W1o=",
         "owner": "NixOS",
         "repo": "nixpkgs",
-        "rev": "d813eb317d8943113d8a1d1fe3a90b8bfe3171d1",
+        "rev": "727668086d6923171b25b6a74064d418ae1edb27",
         "type": "github"
       },
       "original": {
@@ -1176,11 +1176,11 @@
     },
     "nixpkgs-unstable": {
       "locked": {
-        "lastModified": 1765772535,
-        "narHash": "sha256-aq+dQoaPONOSjtFIBnAXseDm9TUhIbe215TPmkfMYww=",
+        "lastModified": 1765934234,
+        "narHash": "sha256-pJjWUzNnjbIAMIc5gRFUuKCDQ9S1cuh3b2hKgA7Mc4A=",
         "owner": "NixOS",
         "repo": "nixpkgs",
-        "rev": "09b8fda8959d761445f12b55f380d90375a1d6bb",
+        "rev": "af84f9d270d404c17699522fab95bbf928a2d92f",
         "type": "github"
       },
       "original": {
@@ -1240,11 +1240,11 @@
         "systems": "systems_5"
       },
       "locked": {
-        "lastModified": 1765796859,
-        "narHash": "sha256-c2YaJUsLGk3WNqIHIU/Pt1fGjNH02ePsHfD5MJlfEe4=",
+        "lastModified": 1766002164,
+        "narHash": "sha256-QtDp8UDjBH0Dr7DgVUQHDU8lgQOHagx3JCRJcMWk5Ms=",
         "owner": "nix-community",
         "repo": "nixvim",
-        "rev": "d8c9d8451d4592dd7de647230f407d4d6370bd8e",
+        "rev": "685d0be1fce70865c71108ef4105749dbd0957f3",
         "type": "github"
       },
       "original": {
@@ -1316,11 +1316,11 @@
         "systems": "systems_6"
       },
       "locked": {
-        "lastModified": 1765855091,
-        "narHash": "sha256-k7+BQDCAEZrKIhZf1mR79jCjvinTQDlXaROKJF4ZaiY=",
+        "lastModified": 1765894398,
+        "narHash": "sha256-vZmKngMAaZ38mUjWeXavagrCE5f4h4s9yIShf2q75I4=",
         "owner": "notashelf",
         "repo": "nvf",
-        "rev": "b750c9075bd88b85692b19c3a6b77015086f3f88",
+        "rev": "cd81bbb904571b538397d72a29e4c84b98480ee1",
         "type": "github"
       },
       "original": {
@@ -1360,11 +1360,11 @@
         ]
       },
       "locked": {
-        "lastModified": 1765858580,
-        "narHash": "sha256-KEDJMxXKSEgywe3I7PTc2m5dAI2dTQwzzylo2cnU3+U=",
+        "lastModified": 1765940228,
+        "narHash": "sha256-G21SwmQsdMLfBIyhLtlPiAHkqOSJzNXTqnFGtMYGxAU=",
         "owner": "thomashoneyman",
         "repo": "purescript-overlay",
-        "rev": "45bbb4f5e657080adfd01d629ee6150c4b8c36f8",
+        "rev": "acca6cfb1b9605b8755b238285fe69ee4090a510",
         "type": "github"
       },
       "original": {
@@ -1465,11 +1465,11 @@
         "tinted-zed": "tinted-zed"
       },
       "locked": {
-        "lastModified": 1765802640,
-        "narHash": "sha256-rLGl6MaC4pwGcLJ14sfFb8r5rbvWb6ZRTfztcLJHwIU=",
+        "lastModified": 1765900102,
+        "narHash": "sha256-Ea1R+dGLu/psLNMgYKoDpVLg9psGq9drKUOOcety1fo=",
         "owner": "nix-community",
         "repo": "stylix",
-        "rev": "4e63fa32d8beefd2f222181e8ca8d41eb9a7e153",
+        "rev": "259af48fe5dc004c11aa2b1339814138517616bf",
         "type": "github"
       },
       "original": {
@@ -1728,11 +1728,11 @@
         ]
       },
       "locked": {
-        "lastModified": 1762938485,
-        "narHash": "sha256-AlEObg0syDl+Spi4LsZIBrjw+snSVU4T8MOeuZJUJjM=",
+        "lastModified": 1766000401,
+        "narHash": "sha256-+cqN4PJz9y0JQXfAK5J1drd0U05D5fcAGhzhfVrDlsI=",
         "owner": "numtide",
         "repo": "treefmt-nix",
-        "rev": "5b4ee75aeefd1e2d5a1cc43cf6ba65eba75e83e4",
+        "rev": "42d96e75aa56a3f70cab7e7dc4a32868db28e8fd",
         "type": "github"
       },
       "original": {
```

Looks like a duplicate of #109661 but the original author was able to solve the issue not understandable by me.

### Error
```
error: Cannot build '/nix/store/y49mj25qjbvckdcp0w6kyiv7hpljx079-mesa-25.2.6.drv'.
       Reason: required system or feature not available
       Required system: 'i686-linux' with features {}
       Current system: 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
error: Cannot build '/nix/store/y3rhbcvhp07pv4n0k0frzrm00qnvwnz8-graphics-drivers-32bit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/frvclsgz2vc1c70v9xi3gv135zgxmpbr-graphics-drivers-32bit
error: Cannot build '/nix/store/wz34jagdxfj046dfdviiqlca18af9x7g-steam-1.0.0.85-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g3v3m105lc47x481g8c086dgkzzfhs3v-steam-1.0.0.85-fhsenv-rootfs
error: Cannot build '/nix/store/rwkbvlc50nffxm3s59s190h6drxsgzy3-steam-run-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ynid5xyfpxflhdmpbxca7nlqvw83qdgw-steam-run-fhsenv-rootfs
error: Cannot build '/nix/store/2pbq5p8v2rla829yy9nq5pbvg0wd9cps-graphics-driver.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qm86721lxp9v9d79qcdxynvsm8spcmnn-graphics-driver.conf
error: Cannot build '/nix/store/j1hvfhz7v9fsdcpa439yy4vxvvzpy92x-steam-1.0.0.85-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zj7i6ixn0d129fvxk3yfpf1w9m0hpgz1-steam-1.0.0.85-bwrap
error: Cannot build '/nix/store/d7ancxz2k1vwjj4c0ng5jribfgfcjvh8-steam-run-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/byqv1viglj11dagyf449vhmx1qq0a9bv-steam-run-bwrap
error: Cannot build '/nix/store/w8kxh6wb4xfmnn1b4scsdkn0h1fh2rgr-steam-1.0.0.85.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jk5ashpd6lamcdk3f5x50jv4z3hq2r5l-steam-1.0.0.85
error: Cannot build '/nix/store/xs0706cl9gg5jiwijx0ad0m0i2rjnliv-tmpfiles.d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/36bpx3gqmn3b10wzbxdpj132bkixdrvj-tmpfiles.d
error: Cannot build '/nix/store/5mcdcsn7vxcp2yv5djklzyxzrwzdypga-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6qn4zygg7dqxlj5wg2ph85m1m6331j7b-etc
error: Cannot build '/nix/store/w2fm5b8bz46r47wxrzjmnhdk9aj5n387-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/abl4fivvd61na6sm09qz5qkaxlrwiwcb-system-path
error: Cannot build '/nix/store/74c2rdmiijlv35dxz4qzzgy7730720w7-nixos-system-hp-25.11.20251218.7276680.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a2kn13paah2797bpwbnzbrdiznqy7bdv-nixos-system-hp-25.11.20251218.7276680
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.20251216.d813eb3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/5kiby46jhzwiqn4cwhslfayxkd9004g5-source`

### Notify maintainers

@jagajaga @Atemu @K900 @mkg20001 @vcunat
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472077
