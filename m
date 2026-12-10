From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.ansible: 15.0.0 -> 15.1.0
Date: Thu, 10 Dec 2026 17:37:34 +0000
Message-ID: <600436.patch.794f474738c1@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/794f474738c1647f1702e75b1828f5a8fde9581e
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index 1d3bdc09a03d..b42c92e5a299 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -24,7 +24,7 @@
 
 let
   pname = "ansible";
-  version = "15.0.0";
+  version = "15.1.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -32,7 +32,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KHGPwICnUOtPq6qH6DfOj79pL4zn6Sn5P40p38hTDEM=";
+    hash = "sha256-F9YIttTm9kJfDNH1PdBV/STy6lko5AXPMtz0uSKQL78=";
   };
 
   # we make ansible-core depend on ansible, not the other way around,
