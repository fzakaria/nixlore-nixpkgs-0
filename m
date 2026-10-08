From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder-tools: 0-unstable-2026-09-21 -> 0-unstable-2026-09-30
Date: Thu, 08 Oct 2026 14:38:27 +0000
Message-ID: <571752.patch.0afdbb898eb8@nixpkgs.nixlore.dev>
In-Reply-To: <571752@nixpkgs.nixlore.dev>
References: <571752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571752/commits/0afdbb898eb833694688cd71587fffe031bfa246
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak-builder-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
index b20a88cbe088..ef0089ea2d63 100644
--- a/pkgs/by-name/fl/flatpak-builder-tools/package.nix
+++ b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
@@ -7,12 +7,12 @@
   enableDeno ? false,
 }:
 let
-  version = "0-unstable-2026-09-21";
+  version = "0-unstable-2026-09-30";
   src = fetchFromGitHub {
     owner = "flatpak";
     repo = "flatpak-builder-tools";
-    rev = "41c20aa10819cdb2a4f3ca171758a96d1955c018";
-    hash = "sha256-h9FAazZz+oOaipXeO1guP3pNMFzs05cYmu+PqCnc39w=";
+    rev = "74697c75b630d7330e77250fc13cb5ea688d9479";
+    hash = "sha256-yr6RTFN/ypqLPzagrjljnY9dhrin+bfbgzhsz3RY9ps=";
   };
 in
 buildEnv {
