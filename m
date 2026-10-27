From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.testrail-api: 1.13.6 -> 1.14.0
Date: Tue, 27 Oct 2026 08:06:09 +0000
Message-ID: <579577.patch.cf3b0c9eab68@nixpkgs.nixlore.dev>
In-Reply-To: <579577@nixpkgs.nixlore.dev>
References: <579577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579577/commits/cf3b0c9eab688e0de73d082ee99baaee87ed2e30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/testrail-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testrail-api/default.nix b/pkgs/development/python-modules/testrail-api/default.nix
index b1b17242357d..67ba69f28dd2 100644
--- a/pkgs/development/python-modules/testrail-api/default.nix
+++ b/pkgs/development/python-modules/testrail-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "testrail-api";
-  version = "1.13.6";
+  version = "1.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tolstislon";
     repo = "testrail-api";
     tag = version;
-    hash = "sha256-xCarEmJM+liyh8T8qG8sqSLXMnFN49yZapbktIElSF0=";
+    hash = "sha256-quAV496VmkMK3qTMLp5Mx4d81pGbaXIW2RE7tGHtAxA=";
   };
 
   build-system = [
