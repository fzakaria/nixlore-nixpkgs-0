From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.50.0 -> 0.50.1
Date: Sun, 20 Jul 2025 10:09:25 +0000
Message-ID: <426871.patch.a2c9fcc76141@nixpkgs.nixlore.dev>
In-Reply-To: <426871@nixpkgs.nixlore.dev>
References: <426871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426871/commits/a2c9fcc76141825cc96b177fc3e7b8d1dd230dfd
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index a41610b398e6..fb957092746d 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "main",
-  "commit_hash": "c4a4c341568944bd4fb9cd503558b2de602c0213",
-  "commit_message": "version: bump to 0.50.0",
-  "date": "2025-07-16",
-  "tag": "v0.50.0"
+  "branch": "v0.50.1-b",
+  "commit_hash": "4e242d086e20b32951fdc0ebcbfb4d41b5be8dcc",
+  "commit_message": "[gha] Nix: update inputs",
+  "date": "2025-07-19",
+  "tag": "v0.50.1"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 95cf03e4f21e..f8eedc72212f 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -89,14 +89,14 @@ assert assertMsg (
 
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.50.0";
+  version = "0.50.1";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mXpj4jmQ4vwVPnsqqoQj87ZY2b1C4TFQlSOhYrjXeDI=";
+    hash = "sha256-ALp/WkfOfXMScwytTmjxpjRNmbezrgFQdEX6n3py7L8=";
   };
 
   postPatch = ''
