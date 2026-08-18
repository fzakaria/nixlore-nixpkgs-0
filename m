From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waylogout: unstable-2023-06-09 -> 0.3
Date: Tue, 18 Aug 2026 19:49:35 +0000
Message-ID: <554039.patch.6c74a4bbfb97@nixpkgs.nixlore.dev>
In-Reply-To: <554039@nixpkgs.nixlore.dev>
References: <554039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554039/commits/6c74a4bbfb97beb8dad2e3c35cd8588b8a77cb57
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waylogout/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/waylogout/package.nix b/pkgs/by-name/wa/waylogout/package.nix
index 718703629fd8..4be519803143 100644
--- a/pkgs/by-name/wa/waylogout/package.nix
+++ b/pkgs/by-name/wa/waylogout/package.nix
@@ -14,15 +14,15 @@
   scdoc,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "waylogout";
-  version = "unstable-2023-06-09";
+  version = "0.3";
 
   src = fetchFromGitHub {
     owner = "loserMcloser";
     repo = "waylogout";
-    rev = "f90e1b8b0f67a2694fafca7beb32828493f3f78e";
-    hash = "sha256-YQtX4t6q2NybuKU3lVcn5XhC0nXcPfEbcXbuFmDZOrw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dsuuTjmZm3IpqXU68LsAz86HNbMFvKhWPYOMG/5Z4jE=";
   };
 
   nativeBuildInputs = [
@@ -49,4 +49,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     mainProgram = "waylogout";
   };
-}
+})
