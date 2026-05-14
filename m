From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.55.0 -> 0.55.1
Date: Thu, 14 May 2026 09:47:22 +0000
Message-ID: <520059.patch.8a62462a67c9@nixpkgs.nixlore.dev>
In-Reply-To: <520059@nixpkgs.nixlore.dev>
References: <520059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520059/commits/8a62462a67c9c30b311da868e0c66935a8a1ed09
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index ae05968752e8..3caf9986dad1 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "main",
-  "commit_hash": "af923e30d1d24f1f4a4f5cb8308065173c1d9539",
-  "commit_message": "version: bump to 0.55.0",
-  "date": "2026-05-09",
-  "tag": "v0.55.0"
+  "branch": "v0.55.1-b",
+  "commit_hash": "a47147bc095e5b3be3eb8bd04f0ac242b968cd4d",
+  "commit_message": "[gha] Nix: update inputs",
+  "date": "2026-05-13",
+  "tag": "v0.55.1"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index c0bbc88bc709..829058ef1eab 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -83,14 +83,14 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.55.0";
+  version = "0.55.1";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZfsIYDDOjeAU8MxMyUitBAZgCgYAm1T8rTGbe8ujC/I=";
+    hash = "sha256-tjoO+3kzYCAJKJCzmh7R4Hzz7zBQKYoCrSSHMeKXxsA=";
   };
 
   postPatch = ''
