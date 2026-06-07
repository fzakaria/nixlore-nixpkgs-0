From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <git@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/61] tableplus: 538 -> 662
Date: Sun, 07 Jun 2026 16:46:54 +0000
Message-ID: <529192.patch.5bfa313fb72d@nixpkgs.nixlore.dev>
In-Reply-To: <529192@nixpkgs.nixlore.dev>
References: <529192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529192/commits/5bfa313fb72d132501807b1330bbd035fc63a8ff
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tableplus/darwin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tableplus/darwin.nix b/pkgs/by-name/ta/tableplus/darwin.nix
index 3326898505e0..ac8d30926499 100644
--- a/pkgs/by-name/ta/tableplus/darwin.nix
+++ b/pkgs/by-name/ta/tableplus/darwin.nix
@@ -7,10 +7,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tableplus";
-  version = "538";
+  version = "662";
   src = fetchurl {
-    url = "https://download.tableplus.com/macos/${finalAttrs.version}/TablePlus.dmg";
-    hash = "sha256-db3dvjEzkqWrEO+lXyImk0cVBkh8MnCwHOYKIg+kRC4=";
+    url = "https://files.tableplus.com/macos/${finalAttrs.version}/TablePlus.dmg";
+    hash = "sha256-VR0sSTZfRjjv+p4DcYciKBJG5DHIwj4KLhTHPGRsSX0=";
   };
 
   sourceRoot = "TablePlus.app";
