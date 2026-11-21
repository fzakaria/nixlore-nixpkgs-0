From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] submit50: 3.2.1 -> 3.2.3
Date: Sat, 21 Nov 2026 07:59:26 +0000
Message-ID: <591198.patch.b2451812bd1b@nixpkgs.nixlore.dev>
In-Reply-To: <591198@nixpkgs.nixlore.dev>
References: <591198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591198/commits/b2451812bd1bc2f62413953b73991dbe9cb4f319
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/submit50/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/submit50/package.nix b/pkgs/by-name/su/submit50/package.nix
index 4aa8139480bc..2ad2026c418f 100644
--- a/pkgs/by-name/su/submit50/package.nix
+++ b/pkgs/by-name/su/submit50/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "submit50";
-  version = "3.2.1";
+  version = "3.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "submit50";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D71d8f2XfLrsDRBuEZK7B96UTUkJLkHsCWchDNO8epI=";
+    hash = "sha256-e6DbXnu49lMz0O1Ce4CK47Y7Lorjc4SU8SuorZ40nT4=";
   };
 
   build-system = [
