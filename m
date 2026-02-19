From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kanidm: 1.2.0 -> 1.3.0
Date: Thu, 19 Feb 2026 04:28:30 +0000
Message-ID: <491972.patch.1e6012a188fe@nixpkgs.nixlore.dev>
In-Reply-To: <491972@nixpkgs.nixlore.dev>
References: <491972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491972/commits/1e6012a188fe42aa59813a42bb25ba12ee72efaf
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no real release notes, here's what we have:
https://github.com/kanidm/kanidm/commit/d9a952b8816054b6f10be564dcd43a7202a2ef02
https://github.com/kanidm/kanidm/pull/4149
---
 pkgs/development/python-modules/kanidm/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/kanidm/default.nix b/pkgs/development/python-modules/kanidm/default.nix
index 39675905e0d1..0eb7bdce7f51 100644
--- a/pkgs/development/python-modules/kanidm/default.nix
+++ b/pkgs/development/python-modules/kanidm/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "kanidm";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kanidm";
     repo = "kanidm";
-    rev = "1774f9428ccdc357d514652acbcae49f6b16687a";
-    hash = "sha256-SE3b9Ug0EZFygGf9lsmVsQzmop9qOMiCUsbO//1QWF8=";
+    rev = "d9a952b8816054b6f10be564dcd43a7202a2ef02";
+    hash = "sha256-JTo883Lq4CbzQ9G5y3XDgBC696r+Fyk5I3m9G9uYwVk=";
   };
 
   sourceRoot = "${src.name}/pykanidm";
@@ -56,6 +56,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/kanidm/kanidm/tree/master/pykanidm";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
+      adamcstephens
       arianvp
       hexa
     ];
