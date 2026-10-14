From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-playwright: 0.9.0 -> 0.10.0
Date: Wed, 14 Oct 2026 13:46:29 +0000
Message-ID: <574013.patch.6f561fc0ade7@nixpkgs.nixlore.dev>
In-Reply-To: <574013@nixpkgs.nixlore.dev>
References: <574013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574013/commits/6f561fc0ade7d20efa9231237fee2eef9acc5411
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytest-playwright/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-playwright/default.nix b/pkgs/development/python-modules/pytest-playwright/default.nix
index 7a3510c35ec1..16acec6f1bdf 100644
--- a/pkgs/development/python-modules/pytest-playwright/default.nix
+++ b/pkgs/development/python-modules/pytest-playwright/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-playwright";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "playwright-pytest";
     tag = "v${version}";
-    hash = "sha256-R8I22TzfkXgNi6SEv149xdbyeUwXUNjwsOHlcieCLwQ=";
+    hash = "sha256-Qnh0J0RVCtIZzaHnsauArmttG60zd2uncDVr4HTCeRU=";
   };
 
   postPatch = ''
@@ -38,7 +38,6 @@ buildPythonPackage rec {
 
   dependencies = [
     playwright
-    pytest-base-url
     python-slugify
   ];
 
