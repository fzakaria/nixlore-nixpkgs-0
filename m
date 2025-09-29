From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picoscope: fix eval without aliases
Date: Mon, 29 Sep 2025 16:52:46 +0000
Message-ID: <447232.patch.1b5c7095b891@nixpkgs.nixlore.dev>
In-Reply-To: <447232@nixpkgs.nixlore.dev>
References: <447232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447232/commits/1b5c7095b8916b777a6f78af0ae575f77613de3b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picoscope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picoscope/package.nix b/pkgs/by-name/pi/picoscope/package.nix
index 9841f081e969..d1c04fda0f14 100644
--- a/pkgs/by-name/pi/picoscope/package.nix
+++ b/pkgs/by-name/pi/picoscope/package.nix
@@ -16,7 +16,7 @@
   patchelf,
   stdenv,
   systemdMinimal,
-  tbb,
+  onetbb,
   writeTextDir,
 }:
 
@@ -36,7 +36,7 @@ let
     openssl
     stdenv.cc.cc.lib
     systemdMinimal
-    tbb
+    onetbb
   ];
 
   gdkLoadersCache = "${gdk-pixbuf.out}/${gdk-pixbuf.moduleDir}.cache";
