From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] submit50: 3.2.0 -> 3.2.1
Date: Tue, 29 Jul 2025 15:25:03 +0000
Message-ID: <429393.patch.4977f9d23a2a@nixpkgs.nixlore.dev>
In-Reply-To: <429393@nixpkgs.nixlore.dev>
References: <429393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429393/commits/4977f9d23a2a3bcb1823ea2ce8a29793f1294668
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/submit50/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/submit50/package.nix b/pkgs/by-name/su/submit50/package.nix
index 652ab9e24f7b..6c6ddcb451bf 100644
--- a/pkgs/by-name/su/submit50/package.nix
+++ b/pkgs/by-name/su/submit50/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "submit50";
-  version = "3.2.0";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "submit50";
     tag = "v${version}";
-    hash = "sha256-i1hO9P3FGamo4b733/U7d2fiWLdnTskrHM2BXxxDePc=";
+    hash = "sha256-D71d8f2XfLrsDRBuEZK7B96UTUkJLkHsCWchDNO8epI=";
   };
 
   build-system = [
@@ -40,7 +40,7 @@ python3Packages.buildPythonApplication rec {
     description = "Tool for submitting student CS50 code";
     homepage = "https://cs50.readthedocs.io/submit50/";
     downloadPage = "https://github.com/cs50/submit50";
-    changelog = "https://github.com/cs50/submit50/releases/tag/v${version}";
+    changelog = "https://github.com/cs50/submit50/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
