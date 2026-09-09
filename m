From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xiphos: 4.4.0 -> 4.5.0
Date: Wed, 09 Sep 2026 19:50:38 +0000
Message-ID: <561712.patch.f746e3ea5c94@nixpkgs.nixlore.dev>
In-Reply-To: <561712@nixpkgs.nixlore.dev>
References: <561712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561712/commits/f746e3ea5c949bf90c5a94dc8d9626143d6a510c
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xiphos/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xi/xiphos/package.nix b/pkgs/by-name/xi/xiphos/package.nix
index 5a8ee1405b61..a64e38e7bf51 100644
--- a/pkgs/by-name/xi/xiphos/package.nix
+++ b/pkgs/by-name/xi/xiphos/package.nix
@@ -17,6 +17,7 @@
   minizip,
   pkg-config,
   speechd-minimal,
+  sqlite,
   sword,
   webkitgtk_4_1,
   wrapGAppsHook3,
@@ -26,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xiphos";
-  version = "4.4.0";
+  version = "4.5.0";
 
   src = fetchFromGitHub {
     owner = "crosswire";
     repo = "xiphos";
     tag = finalAttrs.version;
-    hash = "sha256-csbhlYSn/TFxZV/pGHgJT4Hnqa26BZQUKD/CBHhxi/U=";
+    hash = "sha256-yZEdyjFcWchUOXqU94BC6KAcZRbVUkOEqe2umCnuq2E=";
   };
 
   nativeBuildInputs = [
@@ -57,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libuuid
     minizip
     speechd-minimal
+    sqlite
     sword
     webkitgtk_4_1
   ];
