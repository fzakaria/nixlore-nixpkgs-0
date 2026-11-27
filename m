From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioengiebelgium: 0.8.2 -> 0.14.0
Date: Fri, 27 Nov 2026 12:50:16 +0000
Message-ID: <594084.patch.a5f811638729@nixpkgs.nixlore.dev>
In-Reply-To: <594084@nixpkgs.nixlore.dev>
References: <594084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594084/commits/a5f811638729d484a7246b559fcabab58ac99d37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioengiebelgium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioengiebelgium/default.nix b/pkgs/development/python-modules/aioengiebelgium/default.nix
index 68f62e3b23c2..fbb41b1bfa14 100644
--- a/pkgs/development/python-modules/aioengiebelgium/default.nix
+++ b/pkgs/development/python-modules/aioengiebelgium/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioengiebelgium";
-  version = "0.8.2";
+  version = "0.14.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DaanVervacke";
     repo = "aioengiebelgium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TfecqqRA+2nTMj+8wqSOMznHdFe0ZdVwTM3j557uHB8=";
+    hash = "sha256-wcDkloLyVL9glIWuGib554PYNCD5A4+1en2hx2lxDHI=";
   };
 
   build-system = [ uv-build ];
