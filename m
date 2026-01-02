From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.53.0 -> 0.53.1
Date: Fri, 02 Jan 2026 21:42:49 +0000
Message-ID: <476380.patch.721147581bdb@nixpkgs.nixlore.dev>
In-Reply-To: <476380@nixpkgs.nixlore.dev>
References: <476380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476380/commits/721147581bdb31ac6817a9152f6454675b15afae
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index 88a308d2b0cc..e64ffcd33f8b 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "main",
-  "commit_hash": "ea444c35bb23b6e34505ab6753e069de7801cc25",
-  "commit_message": "version: bump to 0.53.0",
-  "date": "2025-12-29",
-  "tag": "v0.53.0"
+  "branch": "v0.53.1-b",
+  "commit_hash": "ab1d80f3d6aebd57a0971b53a1993b1c1dfe0b09",
+  "commit_message": "version: bump to 0.53.1",
+  "date": "2026-01-02",
+  "tag": "v0.53.1"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index dfd0a3eae580..4a43f8dcaf03 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -92,14 +92,14 @@ assert assertMsg (
 
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.53.0";
+  version = "0.53.1";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1jZK7hqNhQRqhj+2eb/JvnBoARxUgoVXKLSwp2RPmNQ=";
+    hash = "sha256-hzhaKo5Cx/hr0QWXnpbF59TzF1GwVPCdT70Zbcxgyg4=";
   };
 
   postPatch = ''
