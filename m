From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggshield: 1.40.0 -> 1.43.0
Date: Mon, 01 Sep 2025 19:28:53 +0000
Message-ID: <439303.patch.e96a7d5cb424@nixpkgs.nixlore.dev>
In-Reply-To: <439303@nixpkgs.nixlore.dev>
References: <439303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439303/commits/e96a7d5cb4240f6a5f90b0df5218c6df857ed7c5
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ggshield/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ggshield/default.nix b/pkgs/tools/security/ggshield/default.nix
index a197f7e3f85c..d1016fde9c2a 100644
--- a/pkgs/tools/security/ggshield/default.nix
+++ b/pkgs/tools/security/ggshield/default.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ggshield";
-  version = "1.40.0";
+  version = "1.43.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GitGuardian";
     repo = "ggshield";
     tag = "v${version}";
-    hash = "sha256-Y42MBRyjPljUAGTwhH2FS8drUAceuJse8Qd1GbctWQs=";
+    hash = "sha256-5uvHDw11Br8/FrxD/aOx6U9ZxFGljqQcoHB113d6EBQ=";
   };
 
   pythonRelaxDeps = true;
