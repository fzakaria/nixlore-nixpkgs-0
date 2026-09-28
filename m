From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder-tools: 0-unstable-2026-09-12 -> 0-unstable-2026-09-21
Date: Mon, 28 Sep 2026 03:26:40 +0000
Message-ID: <567733.patch.6bdb417bb9dd@nixpkgs.nixlore.dev>
In-Reply-To: <567733@nixpkgs.nixlore.dev>
References: <567733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567733/commits/6bdb417bb9dd7a45fda8de423933e8fe406c079b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak-builder-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
index 37cf2e994269..b20a88cbe088 100644
--- a/pkgs/by-name/fl/flatpak-builder-tools/package.nix
+++ b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
@@ -7,12 +7,12 @@
   enableDeno ? false,
 }:
 let
-  version = "0-unstable-2026-09-12";
+  version = "0-unstable-2026-09-21";
   src = fetchFromGitHub {
     owner = "flatpak";
     repo = "flatpak-builder-tools";
-    rev = "de2225a6dee4818c1339b3cdbf29f90c471fcb7e";
-    hash = "sha256-ih1Bq7MWHP6Vw1+mFoFE5rQpeDLKhldcfHTwQiyEM9I=";
+    rev = "41c20aa10819cdb2a4f3ca171758a96d1955c018";
+    hash = "sha256-h9FAazZz+oOaipXeO1guP3pNMFzs05cYmu+PqCnc39w=";
   };
 in
 buildEnv {
