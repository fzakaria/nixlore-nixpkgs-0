From: "ArisoN" <arison@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire-control-center: 0.6.1 -> 0.6.3
Date: Fri, 30 Oct 2026 02:58:19 +0000
Message-ID: <580787.patch.ecf1f1bfb3d4@nixpkgs.nixlore.dev>
In-Reply-To: <580787@nixpkgs.nixlore.dev>
References: <580787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580787/commits/ecf1f1bfb3d41fd8bf28f6c4436fe1e908f081f1
X-GitHub-Login: ArisoN-ext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipewire-control-center/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipewire-control-center/package.nix b/pkgs/by-name/pi/pipewire-control-center/package.nix
index 63fd831d6ff8..a8cc9867b7a4 100644
--- a/pkgs/by-name/pi/pipewire-control-center/package.nix
+++ b/pkgs/by-name/pi/pipewire-control-center/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pipewire-control-center";
-  version = "0.6.1";
+  version = "0.6.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "knightinfected";
     repo = "PipeWireController";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FAb7Ys4G61Qvc0aNPTCMlhOLPxuQmdZy8LU2azZ+vbc=";
+    hash = "sha256-1r3aHVhirJW8HJZ/Y25sNT/v/sFt0Nr0o8149FPntWo=";
   };
 
   build-system = [
