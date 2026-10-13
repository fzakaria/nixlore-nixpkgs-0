From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-gnutella: 1.3.1 -> 1.3.2
Date: Tue, 13 Oct 2026 12:43:24 +0000
Message-ID: <573583.patch.179287ae3a24@nixpkgs.nixlore.dev>
In-Reply-To: <573583@nixpkgs.nixlore.dev>
References: <573583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573583/commits/179287ae3a24455d292ebfd6bfe6bca58bd116f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk-gnutella/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-gnutella/package.nix b/pkgs/by-name/gt/gtk-gnutella/package.nix
index 47a64efc280d..cac0c2d9d461 100644
--- a/pkgs/by-name/gt/gtk-gnutella/package.nix
+++ b/pkgs/by-name/gt/gtk-gnutella/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk-gnutella";
-  version = "1.3.1";
+  version = "1.3.2";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gtk-gnutella";
     repo = "gtk-gnutella";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xVVmPcXIc5RN1j9PYqHaqllKp+8UQ8S2LU0z23QngFs=";
+    hash = "sha256-b+3dN6YsToObe74tob/S4dbUqFQ8y8M08QYz3tVtAco=";
   };
 
   nativeBuildInputs = [
