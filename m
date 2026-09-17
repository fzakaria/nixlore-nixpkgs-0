From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder-tools: 0-unstable-2026-08-30 -> 0-unstable-2026-09-12
Date: Thu, 17 Sep 2026 20:45:46 +0000
Message-ID: <564335.patch.50f0270e7f5c@nixpkgs.nixlore.dev>
In-Reply-To: <564335@nixpkgs.nixlore.dev>
References: <564335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564335/commits/50f0270e7f5ce6878117c08f1caf4d8856b36a64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak-builder-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
index 1e4df3e3e404..37cf2e994269 100644
--- a/pkgs/by-name/fl/flatpak-builder-tools/package.nix
+++ b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
@@ -7,12 +7,12 @@
   enableDeno ? false,
 }:
 let
-  version = "0-unstable-2026-08-30";
+  version = "0-unstable-2026-09-12";
   src = fetchFromGitHub {
     owner = "flatpak";
     repo = "flatpak-builder-tools";
-    rev = "1fc32195e3e60fe5c97f0af646dec7a99df5962b";
-    hash = "sha256-Yc/fWlwhN38mbejTlM7XG1uY/WpREwETXwWWEMbv7tc=";
+    rev = "de2225a6dee4818c1339b3cdbf29f90c471fcb7e";
+    hash = "sha256-ih1Bq7MWHP6Vw1+mFoFE5rQpeDLKhldcfHTwQiyEM9I=";
   };
 in
 buildEnv {
