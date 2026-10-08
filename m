From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hwi: 3.1.0 -> 3.2.0
Date: Thu, 08 Oct 2026 15:41:20 +0000
Message-ID: <571771.patch.31c98899a01d@nixpkgs.nixlore.dev>
In-Reply-To: <571771@nixpkgs.nixlore.dev>
References: <571771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571771/commits/31c98899a01d0160679ad8eec08d94a626e24f36
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hwi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hwi/default.nix b/pkgs/development/python-modules/hwi/default.nix
index eb065e5086ae..ed16abfbcdda 100644
--- a/pkgs/development/python-modules/hwi/default.nix
+++ b/pkgs/development/python-modules/hwi/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "hwi";
-  version = "3.1.0";
+  version = "3.2.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bitcoin-core";
     repo = "HWI";
     tag = version;
-    hash = "sha256-sQqft+5M+X+91bFqpUrbDRrFzpe/l1+w+pnIHwqezR8=";
+    hash = "sha256-utNt0qaHNP6tzkhDnAMjwwNCKoMo3504oozdRpXnDEw=";
   };
 
   propagatedBuildInputs = [
