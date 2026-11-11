From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jacoco: 0.8.15 -> 0.8.16
Date: Wed, 11 Nov 2026 12:48:37 +0000
Message-ID: <586698.patch.30506c38b2f1@nixpkgs.nixlore.dev>
In-Reply-To: <586698@nixpkgs.nixlore.dev>
References: <586698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586698/commits/30506c38b2f17525acd4340f45515d70214d68bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jacoco/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jacoco/package.nix b/pkgs/by-name/ja/jacoco/package.nix
index 7002324a499d..c7b72be6694f 100644
--- a/pkgs/by-name/ja/jacoco/package.nix
+++ b/pkgs/by-name/ja/jacoco/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jacoco";
-  version = "0.8.15";
+  version = "0.8.16";
 
   src = fetchzip {
     url = "https://search.maven.org/remotecontent?filepath=org/jacoco/jacoco/${finalAttrs.version}/jacoco-${finalAttrs.version}.zip";
     stripRoot = false;
-    hash = "sha256-9B+IkVEWs1hfcI6CSfTIm1EvsuRKiXpHjQfAPGkkqxE=";
+    hash = "sha256-0cMwNMscvGb+3bKSGG971QDxjxCRVfXzdMPu6XbVeyw=";
   };
 
   outputs = [
