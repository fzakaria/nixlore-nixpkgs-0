From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttdl: 6.2.3 -> 6.2.5
Date: Sun, 08 Nov 2026 05:32:18 +0000
Message-ID: <584835.patch.980c22dab9c6@nixpkgs.nixlore.dev>
In-Reply-To: <584835@nixpkgs.nixlore.dev>
References: <584835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584835/commits/980c22dab9c69748dc9f121c4fdadd0567e9624b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttdl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttdl/package.nix b/pkgs/by-name/tt/ttdl/package.nix
index 33940a03ecf1..87a05cbe4f16 100644
--- a/pkgs/by-name/tt/ttdl/package.nix
+++ b/pkgs/by-name/tt/ttdl/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ttdl";
-  version = "6.2.3";
+  version = "6.2.5";
 
   src = fetchFromGitHub {
     owner = "VladimirMarkelov";
     repo = "ttdl";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-OA8hmDPTCqUMdAaaQswCv70ZBHd6USe4Cpol4LavBzY=";
+    sha256 = "sha256-u8xEQ7U4E45cs/KPgYsBFIMS6b98iX6Zm02fYUSNoug=";
   };
 
-  cargoHash = "sha256-eWDYx9hEt77zmEWOkmjs9DRvHOV3y+cwNOvrGa5eo60=";
+  cargoHash = "sha256-57hgd/iB895EpEyiZSnuS/idY4lvsX9AYXqTfbfYC/M=";
 
   meta = {
     description = "CLI tool to manage todo lists in todo.txt format";
