From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtickit: 0.4.5 -> 0.4.6
Date: Mon, 16 Mar 2026 09:45:21 +0000
Message-ID: <500346.patch.59462b0f12e5@nixpkgs.nixlore.dev>
In-Reply-To: <500346@nixpkgs.nixlore.dev>
References: <500346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500346/commits/59462b0f12e5c623aaa7cf75337600f1621ae13f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtickit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtickit/package.nix b/pkgs/by-name/li/libtickit/package.nix
index 5f2246db9fd4..5f96ee50546c 100644
--- a/pkgs/by-name/li/libtickit/package.nix
+++ b/pkgs/by-name/li/libtickit/package.nix
@@ -9,7 +9,7 @@
   unibilium,
 }:
 let
-  version = "0.4.5";
+  version = "0.4.6";
 in
 stdenv.mkDerivation {
   pname = "libtickit";
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
     owner = "leonerd";
     repo = "libtickit";
     rev = "v${version}";
-    hash = "sha256-q8JMNFxmnyOiUso4nXLZjJIBFYR/EF6g45lxVeY0f1s=";
+    hash = "sha256-5KGAPECXIi3V0oF7Gw2KjIIBhfKDDm1PE2k4+ooGmfM=";
   };
 
   patches = [
