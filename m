From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-scheduler: 3.6.0 -> 3.6.1
Date: Mon, 07 Dec 2026 19:21:01 +0000
Message-ID: <598896.patch.ab355ed4c48e@nixpkgs.nixlore.dev>
In-Reply-To: <598896@nixpkgs.nixlore.dev>
References: <598896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598896/commits/ab355ed4c48eb42ecad52d67817a6b289f66376b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-scheduler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-scheduler/default.nix b/pkgs/development/python-modules/swh-scheduler/default.nix
index a642331aa18a..4c5eebb790e6 100644
--- a/pkgs/development/python-modules/swh-scheduler/default.nix
+++ b/pkgs/development/python-modules/swh-scheduler/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-scheduler";
-  version = "3.6.0";
+  version = "3.6.1";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-scheduler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QcVC/H0La6BMR72GdJg0kDznTbPZChmTlrzqCQwKdDs=";
+    hash = "sha256-0A1H+l7rxSRzW8tOwHW8zuBEc40WeH/aOqNI4IShiZc=";
   };
 
   build-system = [
