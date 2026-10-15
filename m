From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.badsecrets: 1.2.1 -> 1.3.0
Date: Thu, 15 Oct 2026 00:47:03 +0000
Message-ID: <574209.patch.caa88099ad0c@nixpkgs.nixlore.dev>
In-Reply-To: <574209@nixpkgs.nixlore.dev>
References: <574209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574209/commits/caa88099ad0cd69fc345662a5cf45659938e2e79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/badsecrets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/badsecrets/default.nix b/pkgs/development/python-modules/badsecrets/default.nix
index 69fafd23c523..7b7e805c2265 100644
--- a/pkgs/development/python-modules/badsecrets/default.nix
+++ b/pkgs/development/python-modules/badsecrets/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "badsecrets";
-  version = "1.2.1";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "badsecrets";
     tag = finalAttrs.version;
-    hash = "sha256-I0CyY8FVFFPRBK04zZ1v2WSv4ovRATZmAWLGwE0Q4pQ=";
+    hash = "sha256-bnN5Q5OfNxNPS7SBuRU7gSSaw08voL+KRERi0paP288=";
   };
 
   pythonRelaxDeps = [
