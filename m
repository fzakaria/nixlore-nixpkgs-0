From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: 0.4.118 -> 0.4.123
Date: Wed, 28 Oct 2026 15:10:31 +0000
Message-ID: <580090.patch.ee624d803a24@nixpkgs.nixlore.dev>
In-Reply-To: <580090@nixpkgs.nixlore.dev>
References: <580090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580090/commits/ee624d803a24584b3fe1be4e8aa6146e59f5be0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 2071e2d63ce0..fe01e869dc2e 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.4.118";
+  version = "0.4.123";
 
   src = fetchFromGitHub {
     owner = "superfly";
@@ -22,11 +22,11 @@ buildGoModule rec {
       cd "$out"
       git rev-parse HEAD > COMMIT
     '';
-    hash = "sha256-mJcHiDQ+RYA3/OZZZzzBCbj2HvVwbdAmXkLDwTrbCjA=";
+    hash = "sha256-CQgcwXqjBmuZ5pS9jAZ0lR8c1DpUNF4UV+fSCSySwCc=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-xIiRAe0MN52IlYTCyMEsaMrN3tHOiVNspTnkNI7qOgI=";
+  vendorHash = "sha256-3e9O/KDqNfBz017fl8vJ1+hRBV4ClK8boYouEZax1RY=";
 
   subPackages = [ "." ];
 
