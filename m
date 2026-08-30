From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nitter: remove
Date: Sun, 30 Aug 2026 15:04:44 +0000
Message-ID: <558073.patch.093b27c0065c@nixpkgs.nixlore.dev>
In-Reply-To: <558073@nixpkgs.nixlore.dev>
References: <558073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558073/commits/093b27c0065cdc7b8a4b36fcaabee76134d86701
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitter/lock.json            | 218 --------------------
 pkgs/by-name/ni/nitter/nitter-version.patch |  17 --
 pkgs/by-name/ni/nitter/package.nix          |  58 ------
 pkgs/top-level/aliases.nix                  |   1 +
 4 files changed, 1 insertion(+), 293 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nitter/lock.json
 delete mode 100644 pkgs/by-name/ni/nitter/nitter-version.patch
 delete mode 100644 pkgs/by-name/ni/nitter/package.nix

diff --git a/pkgs/by-name/ni/nitter/lock.json b/pkgs/by-name/ni/nitter/lock.json
deleted file mode 100644
index 7a5340b86800..000000000000
--- a/pkgs/by-name/ni/nitter/lock.json
+++ /dev/null
@@ -1,218 +0,0 @@
-{
-  "depends": [
-    {
-      "method": "fetchzip",
-      "packages": [
-        "jester"
-      ],
-      "path": "/nix/store/4dxbw27sjzks7j13gdbprhskmdjylscg-source",
-      "ref": "v0.6.0",
-      "rev": "2dfac077170c62cd6ffc73e3dcfa29d29c641dcf",
-      "sha256": "0d35mbx1bgjfmrv8j1qph56law74wzjp3qvr2d0qj9x9d1cddz0p",
-      "srcDir": "",
-      "url": "https://github.com/dom96/jester/archive/2dfac077170c62cd6ffc73e3dcfa29d29c641dcf.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "karax"
-      ],
-      "path": "/nix/store/7wwwlplx2r1pra2yci8ld4kg6s4ckyhm-source",
-      "ref": "1.5.0",
-      "rev": "a1eaaa87af756c21db4524c38cad4a004218f740",
-      "sha256": "1xy3cq1z93x8hpf8c5xarg53vhhscgs4d7aq5x2j3c7hnlcr7kak",
-      "srcDir": "",
-      "url": "https://github.com/karaxnim/karax/archive/a1eaaa87af756c21db4524c38cad4a004218f740.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "sass"
-      ],
-      "path": "/nix/store/d2yidyfsqd850ijxkf3yisp0x61a0crw-source",
-      "ref": "v0.2.0",
-      "rev": "70af832b6eb37b148b0dbbc51085a73163c20041",
-      "sha256": "1xkjygniwpbpqzy2w5w9773jv40dklpwhcc003hbf2rn2ghpvgqw",
-      "srcDir": "src",
-      "url": "https://github.com/dom96/sass/archive/70af832b6eb37b148b0dbbc51085a73163c20041.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "nimcrypto"
-      ],
-      "path": "/nix/store/f2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source",
-      "ref": "v0.7.3^{}",
-      "rev": "b3dbc9c4d08e58c5b7bfad6dc7ef2ee52f2f4c08",
-      "sha256": "1v4rz42lwcazs6isi3kmjylkisr84mh0kgmlqycx4i885dn3g0l4",
-      "srcDir": "",
-      "url": "https://github.com/cheatfate/nimcrypto/archive/b3dbc9c4d08e58c5b7bfad6dc7ef2ee52f2f4c08.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "markdown"
-      ],
-      "path": "/nix/store/3ha9jx6zafxb338r5xi1bydxnjsjppl5-source",
-      "ref": "v0.8.8",
-      "rev": "5a7a7bafd1da23b25332316a7b888e6586f4177a",
-      "sha256": "10b3jmq9dhyfkj3r0jwk9zigrn048jb7xwh7vkbqar5wgfgmqljr",
-      "srcDir": "src",
-      "url": "https://github.com/soasme/nim-markdown/archive/5a7a7bafd1da23b25332316a7b888e6586f4177a.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "packedjson"
-      ],
-      "path": "/nix/store/c6wn9azj0kyvl818a40hzqzis0im8gnb-source",
-      "rev": "9e6fbb6",
-      "sha256": "09yxshkfpacgl6x8f77snjcwz37r519vh7rrnqrnh5npvgk3h24j",
-      "srcDir": "",
-      "url": "https://github.com/Araq/packedjson/archive/9e6fbb6.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "supersnappy"
-      ],
-      "path": "/nix/store/v2i65kqvcgcqmlqllx8gb9ipmaqvwisr-source",
-      "ref": "2.1.4",
-      "rev": "4fed6553d539cbbfb17ab5fea16a58b4f1916e7d",
-      "sha256": "1a55c0v2zy4hgzckaj1bb1q9a5vgxrclrr7zqgbrlg78c7il5inf",
-      "srcDir": "src",
-      "url": "https://github.com/guzba/supersnappy/archive/4fed6553d539cbbfb17ab5fea16a58b4f1916e7d.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "redpool"
-      ],
-      "path": "/nix/store/gwh94rsq3viiy85rzk00xiyfg671ig5d-source",
-      "ref": "v0.2.2",
-      "rev": "fc7869f83d168e6ca1413fe97873140fd5805183",
-      "sha256": "1nvcicdkxpixmzx68bf8f7abjz3n3p5rs3lzf0qh4ggr1y4w7sfm",
-      "srcDir": "src",
-      "url": "https://github.com/zedeus/redpool/archive/fc7869f83d168e6ca1413fe97873140fd5805183.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "redis"
-      ],
-      "path": "/nix/store/d2ccdhm958z9rzampbi2din88753sbia-source",
-      "ref": "v0.4.1",
-      "rev": "a533ab242510e893f75cd8a7c9fac24a6243ec3d",
-      "sha256": "1d0aqfzbsl164lhh3fgk8kzmzz6sg96szzlhgqdaazmyzhg7mhz7",
-      "srcDir": "src",
-      "url": "https://github.com/zedeus/redis/archive/a533ab242510e893f75cd8a7c9fac24a6243ec3d.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "zippy"
-      ],
-      "path": "/nix/store/y7jw44rcmvhwbwd02qh6d6mnrg4xk00v-source",
-      "ref": "0.10.19",
-      "rev": "bcb8c1e1be6abb0a0e35a3c6040cdd9391cc993f",
-      "sha256": "0vk10ap93jqrmzxjjnwm1w45x7fvbihxjqc92nb1ic2y9x33i5v3",
-      "srcDir": "src",
-      "url": "https://github.com/guzba/zippy/archive/bcb8c1e1be6abb0a0e35a3c6040cdd9391cc993f.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "flatty"
-      ],
-      "path": "/nix/store/8lxcz0fmm6myip77ka4sn3fms3m502gd-source",
-      "ref": "0.4.0",
-      "rev": "c7091b096bcf275f47b666ef74bce73eda187ee3",
-      "sha256": "1j56hhf4g5b2sm6190lxlr0qih0mdszk0d39ii79hpyzk787a6dy",
-      "srcDir": "src",
-      "url": "https://github.com/treeform/flatty/archive/c7091b096bcf275f47b666ef74bce73eda187ee3.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "jsony"
-      ],
-      "path": "/nix/store/p34ky5dizbgjilm7g4yfqggz45pdgf2n-source",
-      "ref": "1.1.6",
-      "rev": "bb647e1ca21af25ffdc423bcb96feeeeae963ca2",
-      "sha256": "0f7mp9hf673y14dj84ysdw5xbciqkwx0mn9c12zn105mcmn1f8mm",
-      "srcDir": "src",
-      "url": "https://github.com/treeform/jsony/archive/bb647e1ca21af25ffdc423bcb96feeeeae963ca2.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "oauth"
-      ],
-      "path": "/nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source",
-      "ref": "v0.11",
-      "rev": "ec2e058fc46f04deaf3cb55eca32b3b83c614953",
-      "sha256": "1wv8v4xid64z0wbb814n31gf3c6dzlqr3b83b5ls0kqby73krlsm",
-      "srcDir": "src",
-      "url": "https://github.com/CORDEA/oauth/archive/ec2e058fc46f04deaf3cb55eca32b3b83c614953.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "httpbeast"
-      ],
-      "path": "/nix/store/hx85br48sjcridmda4l35cx7c9imxabg-source",
-      "ref": "v0.4.1",
-      "rev": "abc13d11c210b614960fe8760e581d44cfb2e3e9",
-      "sha256": "1x12ypfj341gjg3rh7zjq1wns8rngfyky6gqgb92lyhlvs7h4xzj",
-      "srcDir": "src",
-      "url": "https://github.com/dom96/httpbeast/archive/abc13d11c210b614960fe8760e581d44cfb2e3e9.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "ws"
-      ],
-      "path": "/nix/store/h214k8m5qdw6ajh45f2wjzld856qcvc6-source",
-      "ref": "0.6.0",
-      "rev": "c9c0c7b51e2e83cc9305a895a0b144a297b4bea8",
-      "sha256": "0x1jahhx0wcfay79v0xqddyadf5ckcilhv25cq1g6rarshcg1zvd",
-      "srcDir": "src",
-      "url": "https://github.com/treeform/ws/archive/c9c0c7b51e2e83cc9305a895a0b144a297b4bea8.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "dotenv"
-      ],
-      "path": "/nix/store/jkf2p6sp0506crd1awpq2x98m527v4mb-source",
-      "ref": "2.0.2",
-      "rev": "19bb965ef04f57128f4f4ea2e690ff9f7d6a81b1",
-      "sha256": "0dk0ixgpxmaz2kf12a3fvzdaknn38qnwgdhp7yag0m5fbhhz2kjc",
-      "srcDir": "src",
-      "url": "https://github.com/euantorano/dotenv.nim/archive/19bb965ef04f57128f4f4ea2e690ff9f7d6a81b1.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "sha1"
-      ],
-      "path": "/nix/store/a6a0ycxsaxpqks42aq9wicj8ars7z7ai-source",
-      "ref": "master",
-      "rev": "92ccc5800bb0ac4865b275a2ce3c1544e98b48bc",
-      "sha256": "00zvvd8ssy22srg74xzapknmgmi82v534npjdrk5805shswfhqdm",
-      "srcDir": "",
-      "url": "https://github.com/onionhammer/sha1/archive/92ccc5800bb0ac4865b275a2ce3c1544e98b48bc.tar.gz"
-    },
-    {
-      "method": "fetchzip",
-      "packages": [
-        "asynctools"
-      ],
-      "path": "/nix/store/qdiiihi53gmbwbj06qa16p8qpks9lvw7-source",
-      "rev": "0e6bdc3ed5bae8c7cc9",
-      "sha256": "111dzyvqlg1r1jngcz3d9px8kfbxpcdi8phs26bxkmbxzjkwrmmv",
-      "srcDir": "",
-      "url": "https://github.com/cheatfate/asynctools/archive/0e6bdc3ed5bae8c7cc9.tar.gz"
-    }
-  ]
-}
diff --git a/pkgs/by-name/ni/nitter/nitter-version.patch b/pkgs/by-name/ni/nitter/nitter-version.patch
deleted file mode 100644
index 94c78ad2d294..000000000000
--- a/pkgs/by-name/ni/nitter/nitter-version.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/src/views/about.nim b/src/views/about.nim
-index e7e8de9..54a6050 100644
---- a/src/views/about.nim
-+++ b/src/views/about.nim
-@@ -3,10 +3,8 @@ import os, strformat
- import karax/[karaxdsl, vdom]
- 
- const
--  date = staticExec("git show -s --format=\"%cd\" --date=format:\"%Y.%m.%d\"")
--  hash = staticExec("git show -s --format=\"%h\"")
--  link = "https://github.com/zedeus/nitter/commit/" & hash
--  version = &"{date}-{hash}"
-+  link = "@url@"
-+  version = "@version@-@rev@"
- 
- var aboutHtml: string
- 
diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
deleted file mode 100644
index 2da1b0e2222c..000000000000
--- a/pkgs/by-name/ni/nitter/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildNimPackage,
-  fetchFromGitHub,
-  nixosTests,
-  replaceVars,
-  unstableGitUpdater,
-}:
-
-buildNimPackage (
-  finalAttrs: prevAttrs: {
-    pname = "nitter";
-    version = "0-unstable-2026-07-11";
-
-    src = fetchFromGitHub {
-      owner = "zedeus";
-      repo = "nitter";
-      rev = "3bc78801b39f0a98f1a424da3f60c4aa60c7025a";
-      hash = "sha256-v+1IkabSbSOf05eAAcw0bPqaujbLtsnDhQZOR1lHAyg=";
-    };
-
-    lockFile = ./lock.json;
-
-    patches = [
-      (replaceVars ./nitter-version.patch {
-        inherit (finalAttrs) version;
-        inherit (finalAttrs.src) rev;
-        url = builtins.replaceStrings [ "archive" ".tar.gz" ] [ "commit" "" ] finalAttrs.src.url;
-      })
-    ];
-
-    postBuild = ''
-      nim compile ${toString finalAttrs.nimFlags} -r tools/gencss
-      nim compile ${toString finalAttrs.nimFlags} -r tools/rendermd
-    '';
-
-    postInstall = ''
-      mkdir -p $out/share/nitter
-      cp -r public $out/share/nitter/public
-    '';
-
-    passthru = {
-      tests = { inherit (nixosTests) nitter; };
-      updateScript = unstableGitUpdater { };
-    };
-
-    meta = {
-      homepage = "https://github.com/zedeus/nitter";
-      description = "Alternative Twitter front-end";
-      license = lib.licenses.agpl3Only;
-      maintainers = with lib.maintainers; [
-        erdnaxe
-        infinidoge
-      ];
-      mainProgram = "nitter";
-    };
-  }
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 44de38746b5b..969f8c928e38 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1813,6 +1813,7 @@ mapAliases {
   nip2 = throw "'nip2' has been removed due to lack of maintenance and relying on gtk2.";
   nitrogen = throw "'nitrogen' has been removed as it depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   nitrokey-fido2-firmware = throw "'nitrokey-fido2-firmware' has been removed as it was broken and unmaintained upstream since 2022"; # Added 2026-03-23
+  nitter = throw "'nitter' has been removed due to being unmaintained by a cease and desist sent to upstream repo"; # Added 2026-08-31
   nix-direnv-flakes = throw "'nix-direnv-flakes' has been renamed to/replaced by 'nix-direnv'"; # Converted to throw 2025-10-27
   nix-ld-rs = throw "'nix-ld-rs' has been renamed to/replaced by 'nix-ld'"; # Converted to throw 2025-10-27
   nix-linter = throw "nix-linter has been removed as it was broken for 3 years and unmaintained upstream"; # Added 2025-09-06
