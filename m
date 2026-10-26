From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsight: add missing CLI dependency
Date: Mon, 26 Oct 2026 10:48:30 +0000
Message-ID: <579174.patch.ca2d13c7b739@nixpkgs.nixlore.dev>
In-Reply-To: <579174@nixpkgs.nixlore.dev>
References: <579174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579174/commits/ca2d13c7b7394bde3a406543338a2228e4f06939
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnsight/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dnsight/default.nix b/pkgs/development/python-modules/dnsight/default.nix
index 5bbc6d5ad08d..8f42f331fa8a 100644
--- a/pkgs/development/python-modules/dnsight/default.nix
+++ b/pkgs/development/python-modules/dnsight/default.nix
@@ -45,6 +45,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    click
     cryptography
     dnspython
     httpx
@@ -55,7 +56,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    click
     hypothesis
     pytest-asyncio
     pytest-cov-stub
