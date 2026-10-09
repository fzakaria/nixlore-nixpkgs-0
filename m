From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phinger-cursors: 2.1 -> 2.2
Date: Fri, 09 Oct 2026 14:32:46 +0000
Message-ID: <572144.patch.6b99f172e3b7@nixpkgs.nixlore.dev>
In-Reply-To: <572144@nixpkgs.nixlore.dev>
References: <572144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572144/commits/6b99f172e3b700bfc4f1edaec455df32711c9581
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phinger-cursors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/phinger-cursors/package.nix b/pkgs/by-name/ph/phinger-cursors/package.nix
index 4db5a9bb47a1..3453b14254a3 100644
--- a/pkgs/by-name/ph/phinger-cursors/package.nix
+++ b/pkgs/by-name/ph/phinger-cursors/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "phinger-cursors";
-  version = "2.1";
+  version = "2.2";
 
   src = fetchurl {
     url = "https://github.com/phisch/phinger-cursors/releases/download/v${version}/phinger-cursors-variants.tar.bz2";
-    sha256 = "sha256-3bcxDGK/jg4nmKJPioZ+Svexejl1e6RcheE/OYj2Rvw=";
+    sha256 = "sha256-RtTPwwo4wZytozOQJ7Wnj3sL908yIOunABxP3Z1ablY=";
   };
 
   sourceRoot = ".";
