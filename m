From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.valkey: update optional-dependencies
Date: Mon, 16 Feb 2026 02:07:01 +0000
Message-ID: <490905.patch.20cb3fa2b5a1@nixpkgs.nixlore.dev>
In-Reply-To: <490905@nixpkgs.nixlore.dev>
References: <490905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490905/commits/20cb3fa2b5a117757e598536e225e1f4a2f36421
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/valkey/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/valkey/default.nix b/pkgs/development/python-modules/valkey/default.nix
index 7df38212e42f..5674542e9016 100644
--- a/pkgs/development/python-modules/valkey/default.nix
+++ b/pkgs/development/python-modules/valkey/default.nix
@@ -11,6 +11,7 @@
 
   # optional-dependencies
   cryptography,
+  libvalkey,
   pyopenssl,
   requests,
 
@@ -49,7 +50,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   optional-dependencies = {
-    # TODO: libvalkey = [ libvalkey ];
+    libvalkey = [ libvalkey ];
     ocsp = [
       cryptography
       pyopenssl
