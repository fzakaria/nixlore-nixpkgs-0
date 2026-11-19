From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 51.2.1 -> 51.4.0
Date: Thu, 19 Nov 2026 21:17:26 +0000
Message-ID: <590604.patch.2fa9d19c0fca@nixpkgs.nixlore.dev>
In-Reply-To: <590604@nixpkgs.nixlore.dev>
References: <590604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590604/commits/2fa9d19c0fca4269349c504ecb0a6928a01dd1ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e39996c59fbccdc75dc79cab655915965999786a)
---
 pkgs/by-name/ko/komikku/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index 0c4ef00bfb71..eb2a0452d9a9 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -25,14 +25,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "komikku";
-  version = "51.2.1";
+  version = "51.4.0";
   pyproject = false;
 
   src = fetchFromCodeberg {
     owner = "valos";
     repo = "Komikku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H1MenTQKAEHZqGsczWe8tFKvyHhBZrnI3YbwjrgFcrY=";
+    hash = "sha256-mvEuw/13ahIqxggZkFWQ05EOl3zDGVnMznrr3ORTQ5k=";
   };
 
   nativeBuildInputs = [
