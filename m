From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpxsee: 16.17 -> 16.19
Date: Mon, 02 Nov 2026 06:51:11 +0000
Message-ID: <582110.patch.906fefae7912@nixpkgs.nixlore.dev>
In-Reply-To: <582110@nixpkgs.nixlore.dev>
References: <582110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582110/commits/906fefae7912cef05f70750cebc8ba556183bbc1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpxsee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpxsee/package.nix b/pkgs/by-name/gp/gpxsee/package.nix
index dde055cd8649..035f270d4573 100644
--- a/pkgs/by-name/gp/gpxsee/package.nix
+++ b/pkgs/by-name/gp/gpxsee/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpxsee";
-  version = "16.17";
+  version = "16.19";
 
   src = fetchFromGitHub {
     owner = "tumic0";
     repo = "GPXSee";
     tag = finalAttrs.version;
-    hash = "sha256-nwGu7N9l5U0+roqOkzXOgPr5gKPWRHETlPxhjQFqif8=";
+    hash = "sha256-eIDhzLBC2mpVjnZYtwfY+oZi4lp8MAbHb3xB2YYGCo4=";
   };
 
   buildInputs = [
