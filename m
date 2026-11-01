From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder-tools: 0-unstable-2026-09-30 -> 0-unstable-2026-10-25
Date: Sun, 01 Nov 2026 09:15:48 +0000
Message-ID: <581688.patch.e45841ad9a5a@nixpkgs.nixlore.dev>
In-Reply-To: <581688@nixpkgs.nixlore.dev>
References: <581688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581688/commits/e45841ad9a5a48896c3c052726e7d5954b5c62fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak-builder-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
index ef0089ea2d63..0420ee7d3fb9 100644
--- a/pkgs/by-name/fl/flatpak-builder-tools/package.nix
+++ b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
@@ -7,12 +7,12 @@
   enableDeno ? false,
 }:
 let
-  version = "0-unstable-2026-09-30";
+  version = "0-unstable-2026-10-25";
   src = fetchFromGitHub {
     owner = "flatpak";
     repo = "flatpak-builder-tools";
-    rev = "74697c75b630d7330e77250fc13cb5ea688d9479";
-    hash = "sha256-yr6RTFN/ypqLPzagrjljnY9dhrin+bfbgzhsz3RY9ps=";
+    rev = "9d86d336a39b9af38b86f114b6ce5820fe260f91";
+    hash = "sha256-gKxnXQGICrWMkf3ZtiW694tMTichvdYx9x53P/wkZvE=";
   };
 in
 buildEnv {
