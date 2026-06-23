From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.55.3 -> 0.55.4
Date: Tue, 23 Jun 2026 20:39:36 +0000
Message-ID: <534734.patch.c20a8ad15528@nixpkgs.nixlore.dev>
In-Reply-To: <534734@nixpkgs.nixlore.dev>
References: <534734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534734/commits/c20a8ad15528e3c5312c65cecb69afa9344374b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a5f30d2338998faee5e41d99cc8db8343592ce7)
---
 pkgs/by-name/hy/hyprland/info.json   | 8 ++++----
 pkgs/by-name/hy/hyprland/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index 82987690e8b5..4d58cbca04d1 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "v0.55.3-b",
-  "commit_hash": "fe5fe79a29ac3adaf3e75560b2f4b7a6d58b31c9",
+  "branch": "v0.55.4-b",
+  "commit_hash": "a0136d8c04687bb36eb8a28eb9d1ff92aea99704",
   "commit_message": "[gha] Nix: update inputs",
-  "date": "2026-06-07",
-  "tag": "v0.55.3"
+  "date": "2026-06-11",
+  "tag": "v0.55.4"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 016902c9a300..3171d7b726d6 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -83,14 +83,14 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.55.3";
+  version = "0.55.4";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g3kzroSoipkMXv5wJWVYQDL+gI1qRJ7UhOrUzyTk9Zs=";
+    hash = "sha256-IuT0HnOr/0rAw+GXr+OwWx89FjA4Og1FqP7vywEwRJM=";
   };
 
   postPatch = ''
