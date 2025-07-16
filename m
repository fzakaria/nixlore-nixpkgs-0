From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtabmap: 0.22.1 -> 0.22.1-rolling
Date: Wed, 16 Jul 2025 08:44:59 +0000
Message-ID: <425721.patch.47ff8dd3c08d@nixpkgs.nixlore.dev>
In-Reply-To: <425721@nixpkgs.nixlore.dev>
References: <425721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425721/commits/47ff8dd3c08d40398405e62f5ac17b743ba4db17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtabmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index a8ac06b59150..44e38aaa28cc 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -38,13 +38,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtabmap";
-  version = "0.22.1";
+  version = "0.22.1-rolling";
 
   src = fetchFromGitHub {
     owner = "introlab";
     repo = "rtabmap";
     tag = finalAttrs.version;
-    hash = "sha256-6kDjIfUgyaqrsVAWO6k0h1qIDN/idMOJJxLpqMQ6DFY=";
+    hash = "sha256-MOJkxGN6JrbkGQjBYIJETBOljMgZDQ0XfHh0ryGtVEQ=";
   };
 
   nativeBuildInputs = [
