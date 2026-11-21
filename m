From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfaidx: 0.9.2.2 -> 0.9.2.3
Date: Sat, 21 Nov 2026 04:56:24 +0000
Message-ID: <591154.patch.fee346fa1636@nixpkgs.nixlore.dev>
In-Reply-To: <591154@nixpkgs.nixlore.dev>
References: <591154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591154/commits/fee346fa1636db3b1ef359fe9ecdd87951012bf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfaidx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfaidx/default.nix b/pkgs/development/python-modules/pyfaidx/default.nix
index 6bd40939e616..18f70d1fa2d2 100644
--- a/pkgs/development/python-modules/pyfaidx/default.nix
+++ b/pkgs/development/python-modules/pyfaidx/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfaidx";
-  version = "0.9.2.2";
+  version = "0.9.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mdshw5";
     repo = "pyfaidx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5F49RHh8q/TvUDt+HaXdeU+FsWBcNep/lSQ7TYs/x3A=";
+    hash = "sha256-36pW2oq2KOrKBw1kSDuZidW5+kt1W5kv13+wAh7z4J8=";
   };
 
   build-system = [
