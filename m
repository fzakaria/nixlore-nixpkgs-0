From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyhocon: 0.3.61 -> 0.3.63
Date: Mon, 23 Mar 2026 16:33:27 +0000
Message-ID: <502705.patch.6b212a4a6ee9@nixpkgs.nixlore.dev>
In-Reply-To: <502705@nixpkgs.nixlore.dev>
References: <502705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502705/commits/6b212a4a6ee962fde5268acf31c7ad88aaa25287
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhocon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhocon/default.nix b/pkgs/development/python-modules/pyhocon/default.nix
index f2e27980f8cb..8937ea0a2b5f 100644
--- a/pkgs/development/python-modules/pyhocon/default.nix
+++ b/pkgs/development/python-modules/pyhocon/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyhocon";
-  version = "0.3.61";
+  version = "0.3.63";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "chimpler";
     repo = "pyhocon";
     tag = version;
-    hash = "sha256-xXx30uxJ8+KPVdYC6yRzEDJbwYSzIO/Gy1xrehvI5ZE=";
+    hash = "sha256-uguNvXBaccAUdQx1zcpn/i3jSa5Y4uWTqkFr6rI4fBc=";
   };
 
   propagatedBuildInputs = [
