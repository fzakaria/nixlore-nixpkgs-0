From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.kerbad: 0.4.4 -> 0.5.6-unstable-2025-10-07
Date: Sun, 02 Nov 2025 20:56:50 +0000
Message-ID: <457902.patch.6b8180b61235@nixpkgs.nixlore.dev>
In-Reply-To: <457902@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902/commits/6b8180b61235bd72209e6f289012bdb9588e3818
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kerbad/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/kerbad/default.nix b/pkgs/development/python-modules/kerbad/default.nix
index 9d2f58b55d84..68e87dcd6dff 100644
--- a/pkgs/development/python-modules/kerbad/default.nix
+++ b/pkgs/development/python-modules/kerbad/default.nix
@@ -18,16 +18,16 @@
   unicrypto,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "kerbad";
-  version = "0.4.4";
+  version = "0.5.6-unstable-2025-10-07";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CravateRouge";
     repo = "kerbad";
-    tag = version;
-    hash = "sha256-pnIn7UOpnCke6voFvOwcONXDd9i/di1lE/57vkg0/0w=";
+    rev = "3c2284de4d2390e22026b550705622ed39e5c05a"; # no tag available
+    hash = "sha256-V4KaF6lsECoLVpGZTZ4p7q9drHSsrsLPI/9zEQpqm3I=";
   };
 
   build-system = [ setuptools ];
@@ -52,7 +52,6 @@ buildPythonPackage rec {
   meta = {
     description = "Kerberos manipulation library in pure Python";
     homepage = "https://github.com/CravateRouge/kerbad";
-    changelog = "https://github.com/CravateRouge/kerbad/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
