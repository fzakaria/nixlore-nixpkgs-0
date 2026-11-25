From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handy: 0.10.0 -> 0.10.2
Date: Wed, 25 Nov 2026 12:01:27 +0000
Message-ID: <593018.patch.228654e14bd7@nixpkgs.nixlore.dev>
In-Reply-To: <593018@nixpkgs.nixlore.dev>
References: <593018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593018/commits/228654e14bd7b8d88a8595ca6d99c5056ac7eda4
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index e484ddddb869..499b284e8def 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -62,7 +62,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "handy";
-  version = "0.10.0";
+  version = "0.10.2";
 
   __structuredAttrs = true;
 
@@ -70,11 +70,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cjpais";
     repo = "Handy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PnL2le8URBs4I3pv9DKh+JLDII20xtDkJEUJghLToXQ=";
+    hash = "sha256-yvbCDA6pjN8y+Ft8HpZxR180aigTHVuZfUbIEWGMsLo=";
   };
 
   cargoRoot = "src-tauri";
-  cargoHash = "sha256-1ae7U/uEa11R0RC6nZthqBVsxojQsGduiiFQlIrHUZA=";
+  cargoHash = "sha256-5m9KEYBRbZlpt/d+/WXHSnygnnEtpiymEjdLAjc33RQ=";
 
   nativeInstallInputs = [ jq ];
 
