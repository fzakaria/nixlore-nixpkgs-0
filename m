From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.57.0 -> 0.57.1
Date: Tue, 03 Nov 2026 11:36:30 +0000
Message-ID: <582649.patch.97116c92e3ee@nixpkgs.nixlore.dev>
In-Reply-To: <582649@nixpkgs.nixlore.dev>
References: <582649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582649/commits/97116c92e3eecf34445248819fa7de06e4ab6ea1
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index b239827c3505..37a1ca133bb0 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "main",
-  "commit_hash": "0aa6745f705f2c4b0a5004eb019ef76e5bbdb426",
-  "commit_message": "VERSION: bump to 0.57.0",
-  "date": "2026-10-28",
-  "tag": "v0.57.0"
+  "branch": "v0.57.1-b",
+  "commit_hash": "acc1aa0bfd4bd575dcb0f76c35ccf12b660a1ab9",
+  "commit_message": "[gha] Nix: update inputs",
+  "date": "2026-11-03",
+  "tag": "v0.57.1"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index f39d4913be26..3f6f1fa537b9 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -91,13 +91,13 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.57.0";
+  version = "0.57.1";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MMn1clKPz3FyrFEq39OqXZ2SO3QBaOOFtAFVIcO+VvU=";
+    hash = "sha256-rzgV88xhWkgYfVMj4QkwV8/BmB7iRzVa1cazEcGyXMg=";
   };
 
   postPatch = ''
