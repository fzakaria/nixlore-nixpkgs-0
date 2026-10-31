From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awswrangler: 3.17.1 -> 3.18.0
Date: Sat, 31 Oct 2026 08:10:28 +0000
Message-ID: <581297.patch.4b043b4b9c0a@nixpkgs.nixlore.dev>
In-Reply-To: <581297@nixpkgs.nixlore.dev>
References: <581297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581297/commits/4b043b4b9c0a2b509b6c2850ae1b09e0351ad4a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awswrangler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awswrangler/default.nix b/pkgs/development/python-modules/awswrangler/default.nix
index 394149050666..3ac190f7d215 100644
--- a/pkgs/development/python-modules/awswrangler/default.nix
+++ b/pkgs/development/python-modules/awswrangler/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "awswrangler";
-  version = "3.17.1";
+  version = "3.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-sdk-pandas";
     tag = finalAttrs.version;
-    hash = "sha256-YnUxgWSVzvkJR83kNDgsB72a8OnycG2q0ao/UvTsfDY=";
+    hash = "sha256-GRsTIdWUruPH5Gruz/5PFH+CiZi2cnSiL/+RaDlkK/Q=";
   };
 
   pythonRelaxDeps = [
