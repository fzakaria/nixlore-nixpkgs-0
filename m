From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sydbox: 3.37.2 -> 3.37.4
Date: Wed, 06 Aug 2025 17:33:41 +0000
Message-ID: <431508.patch.458a6d925556@nixpkgs.nixlore.dev>
In-Reply-To: <431508@nixpkgs.nixlore.dev>
References: <431508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431508/commits/458a6d925556571e65f0c43bc5ef545b1749285e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.exherbo.org/Sydbox/sydbox/-/compare/refs/tags/v3.37.2...v3.37.4

Changelog: https://gitlab.exherbo.org/sydbox/sydbox/-/blob/v3.37.4/ChangeLog.md
---
 pkgs/by-name/sy/sydbox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 59dac6afe740..a716d493efc5 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sydbox";
-  version = "3.37.2";
+  version = "3.37.4";
 
   outputs = [
     "out"
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Sydbox";
     repo = "sydbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XV3eB6XGDwoJK+wpfuARV7F4OqZJfoAqDmsYS8D2AK4=";
+    hash = "sha256-CK2NLuY3BhIafyTeFBxkYqWqodVTAw+abvASyeaiWgY=";
   };
 
-  cargoHash = "sha256-uIcF4mzIYOgSfQVFl6kh3337AmdVFDDXIMXtVCqcoXg=";
+  cargoHash = "sha256-Jv2CWyddLJ7FvEqkceahkjn11K4Hjy/xzjydgHtXxAM=";
 
   nativeBuildInputs = [
     mandoc
