From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: 2.1.9 -> 2.1.10
Date: Tue, 17 Nov 2026 22:17:55 +0000
Message-ID: <589658.patch.1a9355b63346@nixpkgs.nixlore.dev>
In-Reply-To: <589658@nixpkgs.nixlore.dev>
References: <589658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589658/commits/1a9355b633460c44f0f310adf9417c9a2c08d0f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwupd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 5055113cdc78..e7d23fb56b9c 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -122,7 +122,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwupd";
-  version = "2.1.9";
+  version = "2.1.10";
 
   # libfwupd goes to lib
   # daemon, plug-ins and libfwupdplugin go to out
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fwupd";
     repo = "fwupd";
     tag = finalAttrs.version;
-    hash = "sha256-q1fAAb8uwPBd2kunXX271uTo5vkKeRlaMzKN3kGnCy8=";
+    hash = "sha256-6LIgkvueYPRrqCW83pmUuFvIYuQ+RSEMHAJnaEfCjlI=";
   };
 
   patches = [
