From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molecule: 26.6.0 -> 26.9.0
Date: Thu, 24 Sep 2026 06:05:16 +0000
Message-ID: <566400.patch.2c0b04c3025d@nixpkgs.nixlore.dev>
In-Reply-To: <566400@nixpkgs.nixlore.dev>
References: <566400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566400/commits/2c0b04c3025d71bf94c1c27f111dc0c5727fdd55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/molecule/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index a2faf43ba22b..8cb53a7ec6b6 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -23,12 +23,12 @@
 
 buildPythonPackage rec {
   pname = "molecule";
-  version = "26.6.0";
+  version = "26.9.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GHDF9UQkA9d7WVPTRDgiZaUh60lIiFJgwMrAhKo97AI=";
+    hash = "sha256-HEQlTrFz0KOkghe4dNGb+kNmFPsMb6p12bGSqEM2AYg=";
   };
 
   nativeBuildInputs = [
