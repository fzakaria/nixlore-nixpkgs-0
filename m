From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypcode: 3.3.3 -> 4.0.1
Date: Fri, 22 May 2026 16:23:15 +0000
Message-ID: <523078.patch.892abb43f078@nixpkgs.nixlore.dev>
In-Reply-To: <523078@nixpkgs.nixlore.dev>
References: <523078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523078/commits/892abb43f078f043f2223374810441a9cb11951d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypcode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypcode/default.nix b/pkgs/development/python-modules/pypcode/default.nix
index ca01377ca14e..59c071ffa9c9 100644
--- a/pkgs/development/python-modules/pypcode/default.nix
+++ b/pkgs/development/python-modules/pypcode/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypcode";
-  version = "3.3.3";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "pypcode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m3Ee1n6TIbcihTwz1ihpn10gC1YsSlFO17Gj0QVya2A=";
+    hash = "sha256-qQgOtz8TRbP6LkGehSJM8ig6TsmwTz7gy8aA4dozwoc=";
   };
 
   build-system = [
