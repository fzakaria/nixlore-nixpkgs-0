From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyaxmlparser: 0.3.27 -> 0.3.31
Date: Fri, 29 Aug 2025 05:00:11 +0000
Message-ID: <438128.patch.30f2d758dbe6@nixpkgs.nixlore.dev>
In-Reply-To: <438128@nixpkgs.nixlore.dev>
References: <438128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438128/commits/30f2d758dbe609fb09fa57fdbd05608c1a12121c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyaxmlparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyaxmlparser/default.nix b/pkgs/development/python-modules/pyaxmlparser/default.nix
index f27f7ba4f426..931db4ee8f56 100644
--- a/pkgs/development/python-modules/pyaxmlparser/default.nix
+++ b/pkgs/development/python-modules/pyaxmlparser/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.3.27";
+  version = "0.3.31";
   format = "setuptools";
   pname = "pyaxmlparser";
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "appknox";
     repo = "pyaxmlparser";
     rev = "v${version}";
-    hash = "sha256-NtAsO/I1jDEv676yhAgLguQnB/kHdAqPoLt2QFWbvmw=";
+    hash = "sha256-ZV2PyWQfK9xidzGUz7XPAReaVjlB8tMUKQiXoGcFCGs=";
   };
 
   propagatedBuildInputs = [
