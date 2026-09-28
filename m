From: "iridiae" <264424593+iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.cysignals: 1.12.6 -> 1.13.1
Date: Mon, 28 Sep 2026 21:46:14 +0000
Message-ID: <568034.patch.87d28545e3fe@nixpkgs.nixlore.dev>
In-Reply-To: <568034@nixpkgs.nixlore.dev>
References: <568034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568034/commits/87d28545e3fe338ee4dfae2ae58313544aadd7cc
X-GitHub-Login: iridiae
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
