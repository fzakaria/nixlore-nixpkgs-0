From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.55.1 -> 0.55.2
Date: Sat, 16 May 2026 18:20:52 +0000
Message-ID: <521045.patch.931fbb6d26de@nixpkgs.nixlore.dev>
In-Reply-To: <521045@nixpkgs.nixlore.dev>
References: <521045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521045/commits/931fbb6d26de95428859878da786b07de924d93a
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index 3caf9986dad1..c98e8ffb220e 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "v0.55.1-b",
-  "commit_hash": "a47147bc095e5b3be3eb8bd04f0ac242b968cd4d",
-  "commit_message": "[gha] Nix: update inputs",
-  "date": "2026-05-13",
-  "tag": "v0.55.1"
+  "branch": "v0.55.2-b",
+  "commit_hash": "39d7e209c79d451efab1b21151d5938289da838d",
+  "commit_message": "version: bump to 0.55.2",
+  "date": "2026-05-16",
+  "tag": "v0.55.2"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 4923531518e5..c8253c178cf7 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -83,14 +83,14 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.55.1";
+  version = "0.55.2";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tjoO+3kzYCAJKJCzmh7R4Hzz7zBQKYoCrSSHMeKXxsA=";
+    hash = "sha256-RuXKYFqd+yr9ppkbRzq07Jt0IgiNa8nCpyfoBElpSDY=";
   };
 
   postPatch = ''
