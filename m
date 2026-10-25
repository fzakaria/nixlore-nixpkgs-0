From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.entrypoints: 0.4 -> 0.4.2
Date: Sun, 25 Oct 2026 18:51:53 +0000
Message-ID: <578937.patch.e7ca7236c212@nixpkgs.nixlore.dev>
In-Reply-To: <578937@nixpkgs.nixlore.dev>
References: <578937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578937/commits/e7ca7236c2123ad4a19f24089536869b4747dd60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/entrypoints/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/entrypoints/default.nix b/pkgs/development/python-modules/entrypoints/default.nix
index 2d907bb34102..f8934a3f391e 100644
--- a/pkgs/development/python-modules/entrypoints/default.nix
+++ b/pkgs/development/python-modules/entrypoints/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "entrypoints";
-  version = "0.4";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-twbt2qkhihnrzWe1aBjwW7J1ibHKno15e3Sv+tTMrNQ=";
+    hash = "sha256-O+vZos0F4IsSO+dMJ3s23ko46JnbpqhKyZYuvgwi7OY=";
   };
 
   nativeBuildInputs = [ flit-core ];
