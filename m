From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wolf-comm: 0.0.53 -> 0.0.54
Date: Mon, 07 Dec 2026 05:12:28 +0000
Message-ID: <598607.patch.366746c7963f@nixpkgs.nixlore.dev>
In-Reply-To: <598607@nixpkgs.nixlore.dev>
References: <598607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598607/commits/366746c7963f038a8f24271b7f1ff757a8c403f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wolf-comm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wolf-comm/default.nix b/pkgs/development/python-modules/wolf-comm/default.nix
index cfad72f11c55..77ea0db06acc 100644
--- a/pkgs/development/python-modules/wolf-comm/default.nix
+++ b/pkgs/development/python-modules/wolf-comm/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "wolf-comm";
-  version = "0.0.53";
+  version = "0.0.54";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "janrothkegel";
     repo = "wolf-comm";
     tag = version;
-    hash = "sha256-dyQepyWYN+1R+DjMrGW1mEEBMD9wfI8uGrRoXGeWcEk=";
+    hash = "sha256-RixJoXtyi3n+PStLeYHRUydL/iqfgVCSTBMn7HDHmRg=";
   };
 
   build-system = [ setuptools ];
