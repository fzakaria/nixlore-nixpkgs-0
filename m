From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riffdiff: 3.6.2 -> 3.7.0
Date: Sun, 15 Nov 2026 23:36:42 +0000
Message-ID: <588802.patch.4fbe1ea15ce5@nixpkgs.nixlore.dev>
In-Reply-To: <588802@nixpkgs.nixlore.dev>
References: <588802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588802/commits/4fbe1ea15ce5a2abe6a19f064161f87d7dd35265
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riffdiff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/riffdiff/package.nix b/pkgs/by-name/ri/riffdiff/package.nix
index a629f58cc04a..66a4db394907 100644
--- a/pkgs/by-name/ri/riffdiff/package.nix
+++ b/pkgs/by-name/ri/riffdiff/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "riffdiff";
-  version = "3.6.2";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "walles";
     repo = "riff";
     tag = finalAttrs.version;
-    hash = "sha256-dd2Qt67qpgQBtiQnFEq5oY69uZ3Vb+HQYYKyAyelqKI=";
+    hash = "sha256-HODY43et4YYcxp2E7G414auTWh1PSWeAuKRXtltVkU4=";
   };
 
-  cargoHash = "sha256-jr7ejJlrQ97khuX8A9ctDYnSf+0zt2f7YZzbZX+9WWE=";
+  cargoHash = "sha256-YhXlMDR8AdLXBKOuC5rF8l0ltrizyeZrN49AaoQwIEc=";
 
   passthru = {
     tests.version = testers.testVersion { package = riffdiff; };
