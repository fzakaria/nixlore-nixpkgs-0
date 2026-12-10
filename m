From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cython: 3.3.1 -> 3.3.2-1
Date: Thu, 10 Dec 2026 20:08:59 +0000
Message-ID: <600479.patch.c952262e052c@nixpkgs.nixlore.dev>
In-Reply-To: <600479@nixpkgs.nixlore.dev>
References: <600479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600479/commits/c952262e052c972aa70ce263b56ca34348ce9a00
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cython/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index d41aef6c60e6..41032869e152 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cython";
-  version = "3.3.1";
+  version = "3.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cython";
     repo = "cython";
-    tag = finalAttrs.version;
-    hash = "sha256-NuSEJSGfa287DLJZs5wxfe7oh/Pii5rMF1F1wWle0Ck=";
+    tag = "${finalAttrs.version}-1";
+    hash = "sha256-+27CYKdXCg8Jr3isyOV3AQxuiOu1L1/Su1Za5q6TcQw=";
   };
 
   build-system = [
