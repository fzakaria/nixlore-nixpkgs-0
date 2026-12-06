From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hepunits: 2.4.7 -> 2.5.0
Date: Sun, 06 Dec 2026 18:25:03 +0000
Message-ID: <598405.patch.2decd5a13dc2@nixpkgs.nixlore.dev>
In-Reply-To: <598405@nixpkgs.nixlore.dev>
References: <598405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598405/commits/2decd5a13dc28ff13a52290882479d8cfaaafe64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hepunits/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hepunits/default.nix b/pkgs/development/python-modules/hepunits/default.nix
index 972dcc7291d7..e09edf763fbd 100644
--- a/pkgs/development/python-modules/hepunits/default.nix
+++ b/pkgs/development/python-modules/hepunits/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hepunits";
-  version = "2.4.7";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-376enN8mWu6hiWNSyl61BgnhXUl6A8BGa6SpIHY/Yzc=";
+    hash = "sha256-Z3z+Txx9XTzQW1jsXfZP4Ff3R7Iq/HrYjw6JrlOaCdQ=";
   };
 
   build-system = [
