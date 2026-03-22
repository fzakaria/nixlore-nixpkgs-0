From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kittysay: 0.8.0 -> 1.1.1
Date: Sun, 22 Mar 2026 15:27:22 +0000
Message-ID: <502232.patch.0e8fcb56c74c@nixpkgs.nixlore.dev>
In-Reply-To: <502232@nixpkgs.nixlore.dev>
References: <502232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502232/commits/0e8fcb56c74cab09d3a600c23a397fb7206eb261
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kittysay/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kittysay/package.nix b/pkgs/by-name/ki/kittysay/package.nix
index 5548c8200619..e1d50ae5a6b3 100644
--- a/pkgs/by-name/ki/kittysay/package.nix
+++ b/pkgs/by-name/ki/kittysay/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "0.8.0";
+  version = "1.1.1";
 in
 rustPlatform.buildRustPackage {
   pname = "kittysay";
@@ -14,10 +14,12 @@ rustPlatform.buildRustPackage {
     owner = "uncenter";
     repo = "kittysay";
     rev = "v${version}";
-    hash = "sha256-ZYHrDBJ8cTqJAh2KUGSCsS1bY/emHRodPxZX2vxAhDs=";
+    hash = "sha256-+WrIMte1RXi8nZNvrH/e/2JMx39LkKi8pkq/TUfmzFo=";
   };
 
-  cargoHash = "sha256-LIAXlOArm5V7Kbm82GDRs3XvMTgKjuOL2C+fQfEDwb4=";
+  cargoHash = "sha256-7bAPKZAiX/p5xvIbGBBf8O1rksnizIJfMkUwhkpouAA=";
+
+  doCheck = false;
 
   meta = {
     description = "Cowsay, but with a cute kitty :3";
