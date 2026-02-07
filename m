From: "scraptux" <git@thomasjasny.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.grpcio-tools: 1.76.0 -> 1.78.0
Date: Sat, 07 Feb 2026 17:02:10 +0000
Message-ID: <488009.patch.f4a4e82c9091@nixpkgs.nixlore.dev>
In-Reply-To: <488009@nixpkgs.nixlore.dev>
References: <488009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488009/commits/f4a4e82c9091916b0a47252bc909146e06354e53
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
index cd0e267d9c2b..552d257d8085 100644
--- a/pkgs/development/python-modules/grpcio-tools/default.nix
+++ b/pkgs/development/python-modules/grpcio-tools/default.nix
@@ -12,13 +12,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-tools";
-  version = "1.76.0";
+  version = "1.78.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "grpcio_tools";
     inherit version;
-    hash = "sha256-zoAWm15q3z6DAvPrtssMOp8ICJEzq8pLdq1n91H1rYg=";
+    hash = "sha256-Sw3YZWAnQxbhVdklFYJ2+FZFCBkwiLxD4g0/Xf+Vays=";
   };
 
   outputs = [
