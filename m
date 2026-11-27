From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkpwn: 0.6.3 -> 0.6.4
Date: Fri, 27 Nov 2026 00:18:40 +0000
Message-ID: <593918.patch.65d0f68fd4be@nixpkgs.nixlore.dev>
In-Reply-To: <593918@nixpkgs.nixlore.dev>
References: <593918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593918/commits/65d0f68fd4be61bddef5325b669b1ba6c92ccd56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkpwn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/checkpwn/package.nix b/pkgs/by-name/ch/checkpwn/package.nix
index 227359ae8fdf..23c2e367f3f6 100644
--- a/pkgs/by-name/ch/checkpwn/package.nix
+++ b/pkgs/by-name/ch/checkpwn/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "checkpwn";
-  version = "0.6.3";
+  version = "0.6.4";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-EMSq4uK5pDZ3IhakTbKF2ljcIgOeLxydTMmBgwT2iCU=";
+    hash = "sha256-3aXyLu4HxYHLS2gqbe5RV031WEEoz5hYVD4Mt0HuV0w=";
   };
 
-  cargoHash = "sha256-O8EGkW4/OJzSsOG8E1SpdZT87kRc8WMt7Rn5OzzXZrM=";
+  cargoHash = "sha256-ToXUkX1biXlxeymuoi/007eZgqWZO58Yn24Sq8UU6Uc=";
 
   # requires internet access
   checkFlags = [
