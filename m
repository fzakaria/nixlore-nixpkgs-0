From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] safeeyes: 3.5.0 -> 3.6.1
Date: Mon, 23 Nov 2026 21:28:26 +0000
Message-ID: <592273.patch.a3da474d8d0a@nixpkgs.nixlore.dev>
In-Reply-To: <592273@nixpkgs.nixlore.dev>
References: <592273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592273/commits/a3da474d8d0a6f818407058b5f6b94fab568a434
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/safeeyes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/safeeyes/package.nix b/pkgs/by-name/sa/safeeyes/package.nix
index df0556d46c72..5a3afc3de5f7 100644
--- a/pkgs/by-name/sa/safeeyes/package.nix
+++ b/pkgs/by-name/sa/safeeyes/package.nix
@@ -19,12 +19,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "safeeyes";
-  version = "3.5.0";
+  version = "3.6.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-XO+i+JTZHqXPQGkqAPB9ekESZovCfsDs7wMUxKTbdsQ=";
+    hash = "sha256-uU7tbZjq9XFWNPw5BFXAc7DpwI3fdMDotFQDBFXXCIE=";
   };
 
   nativeBuildInputs = [
