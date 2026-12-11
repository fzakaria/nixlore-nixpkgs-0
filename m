From: "Spaceey1" <bruno@gadula.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberia: 0.2.8 -> 0.3.0
Date: Fri, 11 Dec 2026 02:00:55 +0000
Message-ID: <600586.patch.46b949c025f4@nixpkgs.nixlore.dev>
In-Reply-To: <600586@nixpkgs.nixlore.dev>
References: <600586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600586/commits/46b949c025f4612ceedaad76b7ccbdb021914601
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.gay/zutyosh/Cyberia/src/branch/main/CHANGELOG.md

(cherry picked from commit 96b11b711408b09e86f5068c4effd34aa3ea863d)
---
 pkgs/by-name/cy/cyberia/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cy/cyberia/package.nix b/pkgs/by-name/cy/cyberia/package.nix
index 4f868d1c670c..a19a484f23aa 100644
--- a/pkgs/by-name/cy/cyberia/package.nix
+++ b/pkgs/by-name/cy/cyberia/package.nix
@@ -18,7 +18,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cyberia";
-  version = "0.2.8";
+  version = "0.3.0";
 
   __structuredAttrs = true;
 
@@ -27,17 +27,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zutyosh";
     repo = "Cyberia";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MKq3Q0g02JiTnwyjUNv1CzCCmG43ZFCffRa7BmUU5SU=";
+    hash = "sha256-r0q6l7C9B6vXbMaDqiGjB07OVfSb5OU3je1yAqxQJ98=";
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
-  cargoHash = "sha256-ghdZyJt/hE+r/D+FqyLrUNSvVDZf+FRv463K33XrNbs=";
+  cargoHash = "sha256-OOWop+8aBK5wGmW0IAca4KYDo7GSozDkdSmetMhmupQ=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-aZsQHb1Hj7dmz/04E6KJ5AMKKTcN+4fSK8phwDg2YAU=";
+    hash = "sha256-3dlxf+hNgZXh0ZAk6fSJIOoj7Bo+OBThrWuagN3Oc6k=";
   };
 
   nativeBuildInputs = [
