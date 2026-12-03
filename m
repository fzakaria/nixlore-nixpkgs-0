From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsbml: 5.21.2 -> 5.22.0
Date: Thu, 03 Dec 2026 22:11:19 +0000
Message-ID: <597231.patch.2fd050ef4500@nixpkgs.nixlore.dev>
In-Reply-To: <597231@nixpkgs.nixlore.dev>
References: <597231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597231/commits/2fd050ef450042f9feb4e46ff74358417d937df6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsbml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsbml/package.nix b/pkgs/by-name/li/libsbml/package.nix
index ebd426d879d3..f43d4c2878a2 100644
--- a/pkgs/by-name/li/libsbml/package.nix
+++ b/pkgs/by-name/li/libsbml/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsbml";
-  version = "5.21.2";
+  version = "5.22.0";
 
   src = fetchFromGitHub {
     owner = "sbmlteam";
     repo = "libsbml";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zQzVTC2bWV7cgimu6sRq7IA4Kix8ubxVfVQJUo8Ft2Q=";
+    hash = "sha256-r7qe7/guVJEEcoLC/elz03LlxS721SEI8Pz8wdHCNYE=";
   };
 
   nativeBuildInputs = [
