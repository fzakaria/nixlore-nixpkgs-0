From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.55.2 -> 0.55.3
Date: Mon, 08 Jun 2026 01:04:20 +0000
Message-ID: <529343.patch.94fe78dfcc37@nixpkgs.nixlore.dev>
In-Reply-To: <529343@nixpkgs.nixlore.dev>
References: <529343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529343/commits/94fe78dfcc3704a96707b2137cd4bf79fb88afef
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hyprwm/hyprland/compare/v0.55.2...v0.55.3

Changelog: https://github.com/hyprwm/Hyprland/releases/tag/v0.55.3
---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index c98e8ffb220e..82987690e8b5 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "v0.55.2-b",
-  "commit_hash": "39d7e209c79d451efab1b21151d5938289da838d",
-  "commit_message": "version: bump to 0.55.2",
-  "date": "2026-05-16",
-  "tag": "v0.55.2"
+  "branch": "v0.55.3-b",
+  "commit_hash": "fe5fe79a29ac3adaf3e75560b2f4b7a6d58b31c9",
+  "commit_message": "[gha] Nix: update inputs",
+  "date": "2026-06-07",
+  "tag": "v0.55.3"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index c8253c178cf7..016902c9a300 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -83,14 +83,14 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.55.2";
+  version = "0.55.3";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RuXKYFqd+yr9ppkbRzq07Jt0IgiNa8nCpyfoBElpSDY=";
+    hash = "sha256-g3kzroSoipkMXv5wJWVYQDL+gI1qRJ7UhOrUzyTk9Zs=";
   };
 
   postPatch = ''
