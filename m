From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cysignals: 1.12.6 -> 1.13.1
Date: Sat, 03 Oct 2026 09:02:24 +0000
Message-ID: <569717.patch.7ff574e47512@nixpkgs.nixlore.dev>
In-Reply-To: <569717@nixpkgs.nixlore.dev>
References: <569717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569717/commits/7ff574e47512b7038abb411dd49858e1cb25efc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cysignals/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cysignals/default.nix b/pkgs/development/python-modules/cysignals/default.nix
index ca0dcdefee1d..e589e27e0338 100644
--- a/pkgs/development/python-modules/cysignals/default.nix
+++ b/pkgs/development/python-modules/cysignals/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "cysignals";
-  version = "1.12.6";
+  version = "1.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sagemath";
     repo = "cysignals";
     tag = version;
-    hash = "sha256-uZNKmnn1Jf1pERdG4bywpAUClKMw3og+7Q5B0yPlqEY=";
+    hash = "sha256-jZpeUfNACMCzVeJNBgWcvqPsQX9CCcJPDbPo1Zr54V4=";
   };
 
   build-system = [
