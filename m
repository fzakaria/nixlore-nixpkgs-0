From: "TheToddLuci0" <26094248+TheToddLuci0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwenhywfar: 5.14.2 -> 5.14.4
Date: Mon, 30 Nov 2026 17:51:40 +0000
Message-ID: <595686.patch.b80b18d46d40@nixpkgs.nixlore.dev>
In-Reply-To: <595686@nixpkgs.nixlore.dev>
References: <595686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595686/commits/b80b18d46d40b12756b577d7c209fffa3619893b
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2026-126049
Fixes #586712
---
 pkgs/development/libraries/aqbanking/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/aqbanking/sources.nix b/pkgs/development/libraries/aqbanking/sources.nix
index 25d2d331fff5..180a7f1cbfc3 100644
--- a/pkgs/development/libraries/aqbanking/sources.nix
+++ b/pkgs/development/libraries/aqbanking/sources.nix
@@ -1,9 +1,9 @@
 {
   # https://www.aquamaniac.de/rdm/projects/gwenhywfar/files
   gwenhywfar = {
-    version = "5.14.1";
-    hash = "sha256-iRb+qpnLlU+WPyy6jdLf/lfKz38oTa8A6rBxqtb+KrM=";
-    releaseId = "630";
+    version = "5.14.4";
+    hash = "sha256-VbrYPnPpFEaxv7kxp9CYjZYwcmMb4/KZV6XU3Jsx4M8=";
+    releaseId = "664";
   };
 
   # https://www.aquamaniac.de/rdm/projects/libchipcard/files
