From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imgsize: 3.0.3 -> 4.0.1
Date: Wed, 15 Oct 2025 04:01:51 +0000
Message-ID: <452148.patch.a69c329a5a43@nixpkgs.nixlore.dev>
In-Reply-To: <452148@nixpkgs.nixlore.dev>
References: <452148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452148/commits/a69c329a5a43ed26d8579d3efea2b68aa30c01ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imgsize/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/imgsize/default.nix b/pkgs/development/python-modules/imgsize/default.nix
index 0f7bb46a3b66..07c912895eb6 100644
--- a/pkgs/development/python-modules/imgsize/default.nix
+++ b/pkgs/development/python-modules/imgsize/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "imgsize";
-  version = "3.0.3";
+  version = "4.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -18,12 +18,12 @@ buildPythonPackage rec {
     owner = "ojii";
     repo = "imgsize";
     tag = version;
-    sha256 = "sha256-jpEgAqMcQHR5S6EH9mNxrG0+bCyxYFs2P4NxaZxxk/E=";
+    sha256 = "sha256-Cm6dywl9QOtF8qZ3L/XHCeNf3mU1ki5l8RUpWQilBPw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-VgC0tp/X3T9K2ssdoUuBxsWZfe16rMRr2qXfwWsBXHM=";
+    hash = "sha256-8vSBsnNqvHlbSj7m09U9fqBMRHnC2qtpMtWp2KYGA08=";
   };
 
   nativeBuildInputs = [
