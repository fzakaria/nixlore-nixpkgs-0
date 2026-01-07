From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coloquinte: 0.3.1 -> 0.4.3
Date: Wed, 07 Jan 2026 16:52:47 +0000
Message-ID: <477801.patch.7fed1f3ae63e@nixpkgs.nixlore.dev>
In-Reply-To: <477801@nixpkgs.nixlore.dev>
References: <477801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477801/commits/7fed1f3ae63e2ed1e5e1377ae74d1159387f02a1
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coloquinte/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coloquinte/package.nix b/pkgs/by-name/co/coloquinte/package.nix
index 8a326beca66b..f711e84a80bb 100644
--- a/pkgs/by-name/co/coloquinte/package.nix
+++ b/pkgs/by-name/co/coloquinte/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "coloquinte";
-  version = "0.3.1";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "coloquinte";
     repo = "PlaceRoute";
     rev = finalAttrs.version;
-    hash = "sha256-bPDXaNZCNBM0qiu+46cL/zH/41lwqHPqfqTzJaERgVQ=";
+    hash = "sha256-BQg2rVYe1wJOX7YnvgDVpmN6hwBJZKH0fxm+8HC8bvY=";
   };
 
   nativeBuildInputs = [
