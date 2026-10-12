From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acpica-tools: 20260408 -> 20260930
Date: Mon, 12 Oct 2026 16:20:00 +0000
Message-ID: <573267.patch.83e0ac9e348c@nixpkgs.nixlore.dev>
In-Reply-To: <573267@nixpkgs.nixlore.dev>
References: <573267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573267/commits/83e0ac9e348c89ace8a97c19643156949a063e4a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 81b45544703c411a2cb2a911b31bdd9b0c38122b)
---
 pkgs/by-name/ac/acpica-tools/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ac/acpica-tools/package.nix b/pkgs/by-name/ac/acpica-tools/package.nix
index c6027ed0ae27..1fbfcd21f69c 100644
--- a/pkgs/by-name/ac/acpica-tools/package.nix
+++ b/pkgs/by-name/ac/acpica-tools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "acpica-tools";
-  version = "20260408";
+  version = "20260930";
 
   src = fetchFromGitHub {
-    owner = "acpica";
+    owner = "open-acpica";
     repo = "acpica";
     tag = finalAttrs.version;
-    hash = "sha256-m6xugPmjwa/67IB8GiOd0Rasfry/vMbX0lC6OIEbyvU=";
+    hash = "sha256-sUSikZrofGXMjiYG/5/bQCbtT9uSvM/0eeawZrLrm5M=";
   };
 
   nativeBuildInputs = [
@@ -65,9 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://www.acpica.org/";
     description = "ACPICA Tools";
-    changelog = "https://github.com/acpica/acpica/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/open-acpica/acpica/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [
-      iasl
       gpl2Only
       bsd3
     ];
