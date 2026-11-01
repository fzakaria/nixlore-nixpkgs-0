From: "Ketan Vijayvargiya" <vijayvar@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ersatztv, nixos/ersatztv: add font44 to maintainers
Date: Sun, 01 Nov 2026 02:03:54 +0000
Message-ID: <581614.patch.b7ead8f5f1a5@nixpkgs.nixlore.dev>
In-Reply-To: <581614@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614/commits/b7ead8f5f1a573d5a27db0e24e9232fff614d37b
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/misc/ersatztv.nix | 5 ++++-
 nixos/tests/ersatztv.nix                 | 5 ++++-
 pkgs/by-name/er/ersatztv/package.nix     | 5 ++++-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
index faba7cc1d8e6..ad93bd1ee810 100644
--- a/nixos/modules/services/misc/ersatztv.nix
+++ b/nixos/modules/services/misc/ersatztv.nix
@@ -133,5 +133,8 @@ in
 
   };
 
-  meta.maintainers = with maintainers; [ allout58 ];
+  meta.maintainers = with maintainers; [
+    allout58
+    font44
+  ];
 }
diff --git a/nixos/tests/ersatztv.nix b/nixos/tests/ersatztv.nix
index 9066d520294a..4c1e4de24614 100644
--- a/nixos/tests/ersatztv.nix
+++ b/nixos/tests/ersatztv.nix
@@ -2,7 +2,10 @@
 
 {
   name = "ersatztv";
-  meta.maintainers = with lib.maintainers; [ allout58 ];
+  meta.maintainers = with lib.maintainers; [
+    allout58
+    font44
+  ];
 
   nodes.basic =
     { ... }:
diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index 2251874020e2..284a1884757c 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -66,7 +66,10 @@ buildDotnetModule rec {
     description = "Stream custom live channels using your own media";
     homepage = "https://ersatztv.org/";
     license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ allout58 ];
+    maintainers = with lib.maintainers; [
+      allout58
+      font44
+    ];
     mainProgram = "ErsatzTV";
     platforms = dotnet-runtime.meta.platforms;
   };
