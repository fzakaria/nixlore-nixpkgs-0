From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hyprland: 0.51.1 -> 0.52.0
Date: Fri, 07 Nov 2025 17:10:46 +0000
Message-ID: <459517.patch.b62227794759@nixpkgs.nixlore.dev>
In-Reply-To: <459517@nixpkgs.nixlore.dev>
References: <459517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459517/commits/b6222779475950b9b013fc6f4840dd7429decc6d
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index c4fefeb7a047..4b6bf834beda 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "v0.51.1-b",
-  "commit_hash": "71a1216abcc7031776630a6d88f105605c4dc1c9",
-  "commit_message": "[gha] Nix: update inputs",
-  "date": "2025-09-22",
-  "tag": "v0.51.1"
+  "branch": "main",
+  "commit_hash": "f56ec180d3a03a5aa978391249ff8f40f949fb73",
+  "commit_message": "version: bump to 0.52.0",
+  "date": "2025-11-07",
+  "tag": "v0.52.0"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 2797a95b9e4e..21cf792817bd 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -91,14 +91,14 @@ assert assertMsg (
 
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.51.1";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TPlZf0urtvDH4Cb4By06szJmzR4sBlgQATuGQy8bH6U=";
+    hash = "sha256-5jYD01l95U/HTfZMAccAvhSnrWgHIRWEjLi9R4wPIVI=";
   };
 
   postPatch = ''
