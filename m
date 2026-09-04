From: "Ladas552" <me@ladas552.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] norgolith-plugin-sdk: 1.1.1 -> 1.2.0
Date: Fri, 04 Sep 2026 13:39:00 +0000
Message-ID: <559893.patch.a0b99c4e96a0@nixpkgs.nixlore.dev>
In-Reply-To: <559893@nixpkgs.nixlore.dev>
References: <559893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559893/commits/a0b99c4e96a032a76eebc7832752f6ebc35020db
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/norgolith-plugin-sdk/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/norgolith-plugin-sdk/package.nix b/pkgs/by-name/no/norgolith-plugin-sdk/package.nix
index b5fe9dc92375..e7259ecc870b 100644
--- a/pkgs/by-name/no/norgolith-plugin-sdk/package.nix
+++ b/pkgs/by-name/no/norgolith-plugin-sdk/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "norgolith-plugin-sdk";
-  version = "1.1.1";
+  version = "1.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "norgolith";
     repo = "core";
     tag = "norgolith-plugin-sdk-v${finalAttrs.version}";
-    hash = "sha256-jL8Ajv3K70t1eXttqtrm9WoN9QRW6aucK380iJn3ACw=";
+    hash = "sha256-XCcycFHAi3NAVGg7toCLMkVylV0kTAUb5CkLmvplR1w=";
   };
 
-  cargoHash = "sha256-KhsNCVZAFDWVlxTzkpTdDT6RqE9j+nejTj0botqywvM=";
+  cargoHash = "sha256-zNch2yFswY9L9cYckYB7P5lV82XYbFY7Zct9Bw6hjd8=";
 
   cargoRoot = "sdk";
   buildAndTestSubdir = "sdk";
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "SDK for building Norgolith plugins";
     homepage = "https://norgolith.dev";
-    changelog = "https://github.com/norgolith/core/releases/tag/norgolith-plugin-sdk-v${finalAttrs.version}";
+    changelog = "https://github.com/norgolith/core/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = [ lib.maintainers.Ladas552 ];
     mainProgram = "norgolith-plugin-sdk";
