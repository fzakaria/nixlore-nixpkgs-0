From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaq: 3.0.0 -> 3.0.0-gamma
Date: Sun, 10 May 2026 02:53:27 +0000
Message-ID: <518560.patch.6d6a471c7870@nixpkgs.nixlore.dev>
In-Reply-To: <518560@nixpkgs.nixlore.dev>
References: <518560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518560/commits/6d6a471c78707ba1045ae2881163837b99f6328f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jaq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jaq/package.nix b/pkgs/by-name/ja/jaq/package.nix
index 545594988841..7b8e0327a107 100644
--- a/pkgs/by-name/ja/jaq/package.nix
+++ b/pkgs/by-name/ja/jaq/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jaq";
-  version = "3.0.0";
+  version = "3.0.0-gamma";
 
   src = fetchFromGitHub {
     owner = "01mf02";
     repo = "jaq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FhmnJm/MV4WfvhF7DWW6t2D876SIzzq7ODlY2Wmo9mM=";
+    hash = "sha256-2ltG/WnMxuNTqxQeH0JovrPwAnqXKAfAnZaOpFUIWm4=";
   };
 
   strictDeps = true;
 
-  cargoHash = "sha256-37yS5xUj04ZjXvVlji7XNTXbt3avQKmkqUMfovhUrtU=";
+  cargoHash = "sha256-3gjGRDcZWd1Sm7ydmiFPx5Dp/AIgkHe5zgVcqkt2Zlg=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
