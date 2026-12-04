From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.show-in-file-manager: 1.1.6 -> 1.1.8
Date: Fri, 04 Dec 2026 04:00:34 +0000
Message-ID: <597328.patch.f2a3222d9568@nixpkgs.nixlore.dev>
In-Reply-To: <597328@nixpkgs.nixlore.dev>
References: <597328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597328/commits/f2a3222d95685f33c04fa6b20329e9e262f86149
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/show-in-file-manager/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/show-in-file-manager/default.nix b/pkgs/development/python-modules/show-in-file-manager/default.nix
index ee0d3f5696f4..04e09e3f237a 100644
--- a/pkgs/development/python-modules/show-in-file-manager/default.nix
+++ b/pkgs/development/python-modules/show-in-file-manager/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "show-in-file-manager";
-  version = "1.1.6";
+  version = "1.1.8";
   pyproject = true;
 
   src = fetchPypi {
     pname = "show_in_file_manager";
     inherit version;
-    hash = "sha256-VZtZbj5WOADPadc0zSNoJCeanYINHYQWQMXxPgBY+bY=";
+    hash = "sha256-tdaUZGsuWTNy3ilVZQ3/9WZZIYy/CwrfXAIe9SWH36c=";
   };
 
   nativeBuildInputs = [
