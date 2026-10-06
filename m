From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libprojectm: 4.1.7 -> 4.1.8
Date: Tue, 06 Oct 2026 14:20:28 +0000
Message-ID: <570901.patch.db7e69a3510f@nixpkgs.nixlore.dev>
In-Reply-To: <570901@nixpkgs.nixlore.dev>
References: <570901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570901/commits/db7e69a3510f44032ae59ba5b7a0bdeb49a98bd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libprojectm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libprojectm/package.nix b/pkgs/by-name/li/libprojectm/package.nix
index 9c5414cc5e64..8761db03c085 100644
--- a/pkgs/by-name/li/libprojectm/package.nix
+++ b/pkgs/by-name/li/libprojectm/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libprojectm";
-  version = "4.1.7";
+  version = "4.1.8";
 
   src = fetchFromGitHub {
     owner = "projectM-visualizer";
     repo = "projectm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g7a5Ce7dEfOBGn6wMgdwujkWSi+vLeayWHClvH5W1wY=";
+    hash = "sha256-gwAbEb2mYzTYVcOHEejJvAuM9E7BC5iEF2AQqHqdjFA=";
     fetchSubmodules = true;
   };
 
