From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gl3w: 0-unstable-2025-09-23 -> 0-unstable-2025-11-07
Date: Fri, 07 Nov 2025 22:35:02 +0000
Message-ID: <459595.patch.f707d0602097@nixpkgs.nixlore.dev>
In-Reply-To: <459595@nixpkgs.nixlore.dev>
References: <459595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459595/commits/f707d060209707c184b6ed711cde3d559f0af7dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gl3w/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gl3w/package.nix b/pkgs/by-name/gl/gl3w/package.nix
index d1137a0c780e..6b2c9e374b2a 100644
--- a/pkgs/by-name/gl/gl3w/package.nix
+++ b/pkgs/by-name/gl/gl3w/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "gl3w";
-  version = "0-unstable-2025-09-23";
+  version = "0-unstable-2025-11-07";
 
   src = fetchFromGitHub {
     owner = "skaslev";
     repo = "gl3w";
-    rev = "97a85e153d7f43c8d2de8b776a33721e238ddb96";
-    hash = "sha256-cpB/8qo9dDyKPxD6mRriKGZf7N7ei1oL5JtM4jgXsAw=";
+    rev = "d5ba9340cdeb9154323817f5c87e5a5c377fdef7";
+    hash = "sha256-IAI0Ep2s79UT2d8davHnUp65SvE5mubwqVg6ym1Agw4=";
   };
 
   nativeBuildInputs = [
