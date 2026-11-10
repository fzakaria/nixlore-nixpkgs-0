From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsncd: 1.5.3 -> 1.6.0
Date: Tue, 10 Nov 2026 03:30:00 +0000
Message-ID: <585890.patch.61311d0d79cc@nixpkgs.nixlore.dev>
In-Reply-To: <585890@nixpkgs.nixlore.dev>
References: <585890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585890/commits/61311d0d79ccc57b0b8d0882d7a1dcd70dafd733
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsncd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ns/nsncd/package.nix b/pkgs/by-name/ns/nsncd/package.nix
index dbd5f8d491c5..c3419666171e 100644
--- a/pkgs/by-name/ns/nsncd/package.nix
+++ b/pkgs/by-name/ns/nsncd/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "1.5.3";
+  version = "1.6.0";
 in
 
 rustPlatform.buildRustPackage {
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage {
     owner = "twosigma";
     repo = "nsncd";
     tag = "v${version}";
-    hash = "sha256-CyZlvyD8PDPxnIGoQrOvx++GLNBatqfM9c+Ekt0PXHs=";
+    hash = "sha256-elgxyR+/5CGoDusOqU73FCn++h7/HzMKE9luLBkdsv4=";
   };
 
-  cargoHash = "sha256-MC/WMnBrUr16tOhtP9ueHNLb2cLT8o3A6kwWOWLvFPk=";
+  cargoHash = "sha256-5LKWWrYelUInod6zeGcI0oE1an6lhMmTjaVHQHWBqi8=";
 
   checkFlags = [
     # Relies on the test environment to be able to resolve "localhost"
