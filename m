From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder-tools: 0-unstable-2026-06-09 -> 0-unstable-2026-08-30
Date: Mon, 07 Sep 2026 02:51:38 +0000
Message-ID: <560755.patch.acc289b67ff4@nixpkgs.nixlore.dev>
In-Reply-To: <560755@nixpkgs.nixlore.dev>
References: <560755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560755/commits/acc289b67ff46afd6ff095236f77e1cdc76bb4fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak-builder-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
index 0e05cfd3d755..1e4df3e3e404 100644
--- a/pkgs/by-name/fl/flatpak-builder-tools/package.nix
+++ b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
@@ -7,12 +7,12 @@
   enableDeno ? false,
 }:
 let
-  version = "0-unstable-2026-06-09";
+  version = "0-unstable-2026-08-30";
   src = fetchFromGitHub {
     owner = "flatpak";
     repo = "flatpak-builder-tools";
-    rev = "737c0085912f9f7dabf9341d4608e2a77a51a73a";
-    hash = "sha256-fiSSy1858b3V6VFEViQq6nkU57XInnDsB5LByxfpgf4=";
+    rev = "1fc32195e3e60fe5c97f0af646dec7a99df5962b";
+    hash = "sha256-Yc/fWlwhN38mbejTlM7XG1uY/WpREwETXwWWEMbv7tc=";
   };
 in
 buildEnv {
