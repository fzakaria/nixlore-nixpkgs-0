From: "Ben-Miller0" <ben.miller@antimo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Fixed kicad on wayland
Date: Tue, 12 Aug 2025 15:27:47 +0000
Message-ID: <433119.patch.feb7831469cf@nixpkgs.nixlore.dev>
In-Reply-To: <433119@nixpkgs.nixlore.dev>
References: <433119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433119/commits/feb7831469cfb1ceb9c52d5fe12b04e4a2f8e527
X-GitHub-Login: Ben-Miller0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/base.nix        |  1 -
 .../science/electronics/kicad/versions.nix    | 44 +++++++++----------
 pkgs/by-name/wx/wxGTK32/package.nix           |  1 +
 3 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index bb9b954281e5..7fe4150fef85 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -101,7 +101,6 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DKICAD_USE_EGL=ON"
     "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
     # https://gitlab.com/kicad/code/kicad/-/issues/17133
     "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_spice'"
diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
index 515e6f750c4f..54117cfa49f0 100644
--- a/pkgs/applications/science/electronics/kicad/versions.nix
+++ b/pkgs/applications/science/electronics/kicad/versions.nix
@@ -25,45 +25,45 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "9.0-2025-02-21";
+      version =			"9.0-2025-08-12";
       src = {
-        rev = "c4c32aa7bbadd3862fb720457b71e7a19420604c";
-        sha256 = "01zbvg6n8kajilj3q1sp0zpaqz94bq28wrxjax1968wvwv05g0dp";
+        rev =			"9292bf6514c5af9033b3d81109bc8fa8975f9646";
+        sha256 =		"1s8vlhha3q7n9k9xvb212nwszm82bd98crk64s8gs5c8j9z6g6ys";
       };
     };
     libVersion = {
-      version = "9.0-2025-02-21";
+      version =			"9.0-2025-08-12";
       libSources = {
-        symbols.rev = "e1c3371228f97b36c6fd61b66d056184930f078e";
-        symbols.sha256 = "0l8da2ix917jlsj6v5zclc1cb5pvjaxwmys0gjdv55ic31hhfyyw";
-        templates.rev = "3ed4538b0f965d821df63a5fffc4441e723cfe7f";
-        templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev = "ef91963f57028aa095f2d0c4239ba994ea822f73";
-        footprints.sha256 = "16zslgvjg4swgkkvnd9fmiks3wzg63364d03hixiyzcpjlgk2bbk";
-        packages3d.rev = "b40831fd7ea2ca8f9c7282143dbb7d2f5015cd69";
-        packages3d.sha256 = "0bg54lg1iw01gw06ajg34y7x4y36wm6ls3jnpjy13i18d4ik77g4";
+        symbols.rev =		"77ee421d180de82fce2d8c00f1b13a9456b43526";
+        symbols.sha256 =	"0r9aimyrv7p4ykqnwb9ac3fd0dv11zmv2ll6qkmm5s875s35hhfl";
+        templates.rev =		"6e651a795134380ac0dc3df1417d11cfab228033";
+        templates.sha256 =	"0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
+        footprints.rev =	"3ef8a3e0691599c633864118a3241e1cbeb873f1";
+        footprints.sha256 =	"1ysnj0973y05nn016hxrghccfv65cas772i369xflay0sns8anqf";
+        packages3d.rev =	"4c91925fde1402cc6da61d97cfb30a3de08d5bb6";
+        packages3d.sha256 =	"0njv4y31k62qhcx0xxcl94p34jgna8z4bs3hwjwzjfmp7ddl2dyx";
       };
     };
   };
   "kicad-unstable" = {
     kicadVersion = {
-      version = "2025-02-21";
+      version =			"2025-08-12";
       src = {
-        rev = "878cf768d6552131494aa792dc20e6ccf67baf75";
-        sha256 = "0ky0a7y6gf409y8bwpngiirqin4ivbcjnk8gjdj1a6w79x559sr8";
+        rev =			"845c67fca31c3f2b88bd5cfd16ff951171617b2f";
+        sha256 =		"146iy4vgr3v29fpwsmv0m3hv22yk460xcx5fq7h01kilgnzb0q6p";
       };
     };
     libVersion = {
-      version = "2025-02-21";
+      version =			"2025-08-12";
       libSources = {
-        symbols.rev = "da86acd48809fd61876223c8bf0e4e7793c52e9a";
-        symbols.sha256 = "1sdpg58wbyyrghjd0jqw5iw2094mjy2v9jmwn5zrj4jm6f51g1kd";
+        symbols.rev =		"b025124b0f67c302875525331b939c26f41c8e9b";
+        symbols.sha256 =	"19ryqa0isnvsrq41s3vgfnz1j35jr2pkxydw6caiq8yjz4cddxrk";
         templates.rev = "3ed4538b0f965d821df63a5fffc4441e723cfe7f";
         templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev = "e515f1c3213317d436e492c8c06620ef4caca84e";
-        footprints.sha256 = "16zslgvjg4swgkkvnd9fmiks3wzg63364d03hixiyzcpjlgk2bbk";
-        packages3d.rev = "d5db5cea003fe2b4b1c9b145f5fcbd5fdb48f8ca";
-        packages3d.sha256 = "0bg54lg1iw01gw06ajg34y7x4y36wm6ls3jnpjy13i18d4ik77g4";
+        footprints.rev =	"cd9136d6a2eab8991b68cc5b4757c154bcde5a5e";
+        footprints.sha256 =	"15kdg661pq79npwb4j28hllqrvwygsz5rblzbdishiikysrba8wl";
+        packages3d.rev =	"ac81eb00c35b1de8492e34f0dfe0f7930d462263";
+        packages3d.sha256 =	"17lj3gg7926fs3yy89likpnc8s9h568b1mw2adjnbj68zy57mh4y";
       };
     };
   };
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index b3021bcf15bb..213fccef03a6 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation rec {
     "--disable-rpath"
     "--enable-repro-build"
     "--enable-webrequest"
+    "--disable-glcanvasegl"
     (if compat28 then "--enable-compat28" else "--disable-compat28")
     (if compat30 then "--enable-compat30" else "--disable-compat30")
   ]
