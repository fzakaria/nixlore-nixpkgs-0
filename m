From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.essentials: 1.1.6 -> 1.1.8
Date: Thu, 09 Oct 2025 13:14:02 +0000
Message-ID: <450279.patch.3f7bc3fd5941@nixpkgs.nixlore.dev>
In-Reply-To: <450279@nixpkgs.nixlore.dev>
References: <450279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450279/commits/3f7bc3fd5941f38dd98cebeaac3f4cd2518dcfbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/essentials/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/essentials/default.nix b/pkgs/development/python-modules/essentials/default.nix
index 77a7fae225da..3ff72d6c705a 100644
--- a/pkgs/development/python-modules/essentials/default.nix
+++ b/pkgs/development/python-modules/essentials/default.nix
@@ -10,14 +10,14 @@
 }:
 buildPythonPackage rec {
   pname = "essentials";
-  version = "1.1.6";
+  version = "1.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Neoteroi";
     repo = "essentials";
     tag = "v${version}";
-    hash = "sha256-wOZ0y6sAPEy2MgcwmM9SjnULe6oWlVuNeC7Zl070CK4=";
+    hash = "sha256-SP5DAVsxxoCyKebRfI6sT4IK2/Z1XiGY7Hx3APtbHs0=";
   };
 
   build-system = [ hatchling ];
