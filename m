From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testdisk: split man & doc outputs
Date: Mon, 09 Feb 2026 13:22:20 +0000
Message-ID: <488727.patch.912cc8d500f7@nixpkgs.nixlore.dev>
In-Reply-To: <488727@nixpkgs.nixlore.dev>
References: <488727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488727/commits/912cc8d500f739a906fc57a54f4369e7f12dec8e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/testdisk/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
index ca47782144d0..30734556c010 100644
--- a/pkgs/tools/system/testdisk/default.nix
+++ b/pkgs/tools/system/testdisk/default.nix
@@ -62,6 +62,12 @@ stdenv.mkDerivation rec {
 
   env.NIX_CFLAGS_COMPILE = "-Wno-unused";
 
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
   meta = {
     homepage = "https://www.cgsecurity.org/wiki/Main_Page";
     downloadPage = "https://www.cgsecurity.org/wiki/TestDisk_Download";
