From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riffdiff: 3.6.1 -> 3.6.2
Date: Thu, 20 Aug 2026 11:48:09 +0000
Message-ID: <554673.patch.30c5a5a9cee6@nixpkgs.nixlore.dev>
In-Reply-To: <554673@nixpkgs.nixlore.dev>
References: <554673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554673/commits/30c5a5a9cee66cf52cbb9903e75a0e186ee85e2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riffdiff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/riffdiff/package.nix b/pkgs/by-name/ri/riffdiff/package.nix
index 9f4ca851757c..a629f58cc04a 100644
--- a/pkgs/by-name/ri/riffdiff/package.nix
+++ b/pkgs/by-name/ri/riffdiff/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "riffdiff";
-  version = "3.6.1";
+  version = "3.6.2";
 
   src = fetchFromGitHub {
     owner = "walles";
     repo = "riff";
     tag = finalAttrs.version;
-    hash = "sha256-2C1aD9sXh/+spNxbLbw13WAJ6ijdYqkWgPbKrw3zTm0=";
+    hash = "sha256-dd2Qt67qpgQBtiQnFEq5oY69uZ3Vb+HQYYKyAyelqKI=";
   };
 
-  cargoHash = "sha256-Jg9c7tSjluhHSl2GoZkZlkBs+ojCGjjQ3dheROUC60g=";
+  cargoHash = "sha256-jr7ejJlrQ97khuX8A9ctDYnSf+0zt2f7YZzbZX+9WWE=";
 
   passthru = {
     tests.version = testers.testVersion { package = riffdiff; };
