From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whenever: 0.10.0 -> 0.10.1.dev0
Date: Sun, 28 Jun 2026 15:27:11 +0000
Message-ID: <536338.patch.1bbb449d0072@nixpkgs.nixlore.dev>
In-Reply-To: <536338@nixpkgs.nixlore.dev>
References: <536338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536338/commits/1bbb449d00721615874099b97f8881b908dfe307
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whenever/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whenever/default.nix b/pkgs/development/python-modules/whenever/default.nix
index 6a8b36176c7e..d7ae8127394b 100644
--- a/pkgs/development/python-modules/whenever/default.nix
+++ b/pkgs/development/python-modules/whenever/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "whenever";
-  version = "0.10.0";
+  version = "0.10.1.dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ariebovenberg";
     repo = "whenever";
     tag = version;
-    hash = "sha256-Ndkh0+UOrn4mHYamp2XSjWa8Mg8cpsnt5Y8MFDHWrXA=";
+    hash = "sha256-VTKli3RRGnXKtoVS2bJjgz+QERHdA5l9YbYkY1wUdkQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
