From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] curv: 0.5-unstable-2025-01-20 -> 0.5-unstable-2026-01-17
Date: Tue, 06 Jan 2026 22:23:29 +0000
Message-ID: <477571.patch.9da49e68e156@nixpkgs.nixlore.dev>
In-Reply-To: <477571@nixpkgs.nixlore.dev>
References: <477571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477571/commits/9da49e68e156a7218f1a68a6f2827e8403f9541a
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index afc56199ca7e..c55391fcf135 100644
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
+    rev = "1c2eb68e47e3c61a98e39cd3c50f90691c5a268d";
+    hash = "sha256-PuRBnJswrg+PjtU6ize+PjoBpQSSEzO2CeCx9mQF+3w=";
     fetchSubmodules = true;
   };
 
