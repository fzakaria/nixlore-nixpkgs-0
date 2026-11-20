From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satochip-utils: 0.4.1 -> 0.4.2
Date: Fri, 20 Nov 2026 13:02:01 +0000
Message-ID: <590850.patch.f6fb98b71085@nixpkgs.nixlore.dev>
In-Reply-To: <590850@nixpkgs.nixlore.dev>
References: <590850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590850/commits/f6fb98b710854ec1fb6384fe8d2c8c0ff480b730
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satochip-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
index 19e8a325c4b7..cc39e83dbca8 100644
--- a/pkgs/by-name/sa/satochip-utils/package.nix
+++ b/pkgs/by-name/sa/satochip-utils/package.nix
@@ -9,7 +9,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "satochip-utils";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication rec {
     owner = "Toporin";
     repo = "Satochip-Utils";
     tag = "v${version}";
-    hash = "sha256-/Qx9bETVOzGljXJSFAY1iUc1OoEtcNU3rKIhOD0ZDKY=";
+    hash = "sha256-w/ZdP5EZngD2TenGTzYLKK6zuvNfI89AoPYLFOYpza8=";
   };
 
   build-system = [ python3Packages.setuptools ];
