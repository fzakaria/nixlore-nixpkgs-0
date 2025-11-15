From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curv: 0.5-unstable-2025-01-20 -> 0.5-unstable-2026-01-17
Date: Sat, 15 Nov 2025 02:00:29 +0000
Message-ID: <461788.patch.74da7bab8e82@nixpkgs.nixlore.dev>
In-Reply-To: <461788@nixpkgs.nixlore.dev>
References: <461788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461788/commits/74da7bab8e82fa20bd795377686fe9a6c7d9c999
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index afc56199ca7e..c68153bd1060 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation {
   pname = "curv";
-  version = "0.5-unstable-2025-01-20";
+  version = "0.5-unstable-2026-01-17";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "doug-moen";
     repo = "curv";
-    rev = "ef082c6612407dd8abce06015f9a16b1ebf661b8";
-    hash = "sha256-BGL07ZBA+ao3fg3qp56sVTe+3tM2SOp8TGu/jF7SVlM=";
+    rev = "3c8299e9ac8d8fed6110a65942b4f7fca173c649";
+    hash = "sha256-7dOYR7pA/wXe+tdLn+IsoyZ42y+ZZ4+g3J2NHeLqftQ=";
     fetchSubmodules = true;
   };
 
