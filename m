From: "Junaid Q" <j@junaidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] cozempic: 1.8.2
Date: Thu, 16 Apr 2026 08:57:04 +0000
Message-ID: <510534.patch.33e7af705080@nixpkgs.nixlore.dev>
In-Reply-To: <510534@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534/commits/33e7af705080f31e5cf152bfdc654f58f46d0fd1
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozempic/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
index 1333b71953a4..48cd621acf72 100644
--- a/pkgs/by-name/co/cozempic/package.nix
+++ b/pkgs/by-name/co/cozempic/package.nix
@@ -6,19 +6,18 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cozempic";
-  version = "1.8.0";
+  version = "1.8.2";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-EEBnR3isXLTTeVeihk/UEj4BIGa4lCMYUR0LdWue3Qo=";
+    hash = "sha256-7/dZMOmod6gJHXJFwtPsUf4JsySTlq6sMX0BckoWFR0=";
   };
 
   build-system = [ python3Packages.setuptools ];
 
-  # Zero runtime dependencies — Python stdlib only.
   pythonImportsCheck = [ "cozempic" ];
 
   meta = {
