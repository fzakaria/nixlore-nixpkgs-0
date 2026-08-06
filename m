From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] questdb: 9.4.3 -> 10.2.0
Date: Thu, 06 Aug 2026 21:02:11 +0000
Message-ID: <549989.patch.39787c60fb5b@nixpkgs.nixlore.dev>
In-Reply-To: <549989@nixpkgs.nixlore.dev>
References: <549989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549989/commits/39787c60fb5bb47774f9a316c3866f30c3df88c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/questdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/questdb/package.nix b/pkgs/by-name/qu/questdb/package.nix
index ea5d0fde45ca..b3b81a1cccd4 100644
--- a/pkgs/by-name/qu/questdb/package.nix
+++ b/pkgs/by-name/qu/questdb/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "questdb";
-  version = "9.4.3";
+  version = "10.2.0";
 
   src = fetchurl {
     url = "https://github.com/questdb/questdb/releases/download/${finalAttrs.version}/questdb-${finalAttrs.version}-no-jre-bin.tar.gz";
-    hash = "sha256-f8EaA7jiq4UxQia3sQvtVN/v4dh8fsg26FyK1hdefVw=";
+    hash = "sha256-BJmHgfvfP7lvERLj++j9IoQ/SQvKRqts4rNRxIIjVJg=";
   };
 
   nativeBuildInputs = [
