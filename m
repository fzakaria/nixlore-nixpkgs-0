From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.54.2 -> 0.54.3
Date: Sun, 29 Mar 2026 08:53:57 +0000
Message-ID: <504639.patch.38eccbbf297c@nixpkgs.nixlore.dev>
In-Reply-To: <504639@nixpkgs.nixlore.dev>
References: <504639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504639/commits/38eccbbf297c50f304d58cbbe921833d3d3967d8
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index 03459cad5614..a20324489ca8 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "v0.54.2-b",
-  "commit_hash": "59f9f2688ac508a0584d1462151195a6c4992f99",
-  "commit_message": "version: bump to 0.54.2",
-  "date": "2026-03-10",
-  "tag": "v0.54.2"
+  "branch": "v0.54.3-b",
+  "commit_hash": "521ece463c4a9d3d128670688a34756805a4328f",
+  "commit_message": "version: bump to 0.54.3",
+  "date": "2026-03-27",
+  "tag": "v0.54.3"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 6a2a3c42932b..2af08df87af1 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -80,14 +80,14 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.54.2";
+  version = "0.54.3";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YF31zdrg7ctjD2CR+8rzKNsR0luYgoq8lhRkzd6myL8=";
+    hash = "sha256-e+mVjQL3V+xoaH1c3YqAzRq9wwiuEYQTOgZlK0LwfYA=";
   };
 
   postPatch = ''
