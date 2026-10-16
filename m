From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: 0.4.111 -> 0.4.118
Date: Fri, 16 Oct 2026 11:46:04 +0000
Message-ID: <574812.patch.fc9793082156@nixpkgs.nixlore.dev>
In-Reply-To: <574812@nixpkgs.nixlore.dev>
References: <574812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574812/commits/fc97930821562df086372d66da7dec5d3362951c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 07f4452d28b0..2071e2d63ce0 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.4.111";
+  version = "0.4.118";
 
   src = fetchFromGitHub {
     owner = "superfly";
@@ -22,11 +22,11 @@ buildGoModule rec {
       cd "$out"
       git rev-parse HEAD > COMMIT
     '';
-    hash = "sha256-5FXBwXheYsG8dz5rP0WEdcn4ll84QpBImcoXgCNQXz8=";
+    hash = "sha256-mJcHiDQ+RYA3/OZZZzzBCbj2HvVwbdAmXkLDwTrbCjA=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-Td/SSBvTTz4SwGwQEauNMz5o43/o347bm7+uLG5cAa0=";
+  vendorHash = "sha256-xIiRAe0MN52IlYTCyMEsaMrN3tHOiVNspTnkNI7qOgI=";
 
   subPackages = [ "." ];
 
