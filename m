From: "Masum Reza" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.52.1 -> 0.52.2 (#467721)
Date: Thu, 07 May 2026 19:17:16 +0000
Message-ID: <517788.patch.5ecd8e4e01c9@nixpkgs.nixlore.dev>
In-Reply-To: <517788@nixpkgs.nixlore.dev>
References: <517788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517788/commits/5ecd8e4e01c94ce7be9913e2550e56fba18e54f9
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8067edc1a8a970cf0f3ca7cf6901c0a824dd26e9)
---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index e95c789633a6..a58f9bf3c70f 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "v0.52.1-b",
-  "commit_hash": "967c3c7404d4fa00234e29c70df3e263386d2597",
-  "commit_message": "version: bump to 0.52.1",
-  "date": "2025-11-09",
-  "tag": "v0.52.1"
+  "branch": "v0.52.2-b",
+  "commit_hash": "386376400119dd46a767c9f8c8791fd22c7b6e61",
+  "commit_message": "[gha] Nix: update inputs",
+  "date": "2025-12-03",
+  "tag": "v0.52.2"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index ea7641639e2d..4c0c200850e2 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -91,14 +91,14 @@ assert assertMsg (
 
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.52.1";
+  version = "0.52.2";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lr8kwriXtUxjYsi1sGRMIR2LZilgrxYQA1TTmbpSJ+g=";
+    hash = "sha256-R2Hm7XbW8CTLEIeYCAlSQ3U5bFhn76FC17hEy/ws8EM=";
   };
 
   postPatch = ''
