From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ida-domain: 0.5.1 -> 0.6.0
Date: Sun, 22 Nov 2026 09:19:17 +0000
Message-ID: <591658.patch.4cefee6b7783@nixpkgs.nixlore.dev>
In-Reply-To: <591658@nixpkgs.nixlore.dev>
References: <591658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591658/commits/4cefee6b778344f4903532c1e93c6c76d0cfbb72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ida-domain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ida-domain/default.nix b/pkgs/development/python-modules/ida-domain/default.nix
index cf35a33dfb84..0fb2a476d416 100644
--- a/pkgs/development/python-modules/ida-domain/default.nix
+++ b/pkgs/development/python-modules/ida-domain/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-domain";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "HexRaysSA";
     repo = "ida-domain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vlVJnRaRNMelQ3w1SgCDvtIQJKBuULLOqKKdAvDK2y4=";
+    hash = "sha256-1HprtLuVMwlj7bIYgHD0kQHS/nd7l0fPDEzk0o22M7A=";
   };
 
   build-system = [ hatchling ];
