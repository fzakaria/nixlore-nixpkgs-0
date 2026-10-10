From: "ArisoN" <arison@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire-control-center: 0.6.0 -> 0.6.1
Date: Sat, 10 Oct 2026 18:59:12 +0000
Message-ID: <572576.patch.99ccba151b76@nixpkgs.nixlore.dev>
In-Reply-To: <572576@nixpkgs.nixlore.dev>
References: <572576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572576/commits/99ccba151b761187627d3b3d6e4a55791252bd3b
X-GitHub-Login: ArisoN-ext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/knightinfected/PipeWireController/compare/v0.6.0...v0.6.1

Changelog: https://github.com/knightinfected/PipeWireController/blob/refs/tags/v0.6.1/CHANGELOG.md
---
 pkgs/by-name/pi/pipewire-control-center/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipewire-control-center/package.nix b/pkgs/by-name/pi/pipewire-control-center/package.nix
index ff013589219a..63fd831d6ff8 100644
--- a/pkgs/by-name/pi/pipewire-control-center/package.nix
+++ b/pkgs/by-name/pi/pipewire-control-center/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pipewire-control-center";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "knightinfected";
     repo = "PipeWireController";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yoM4tr3yJEt2QlTmYAWiTm28SEZ5LWk5JrA6YVQ+d8k=";
+    hash = "sha256-FAb7Ys4G61Qvc0aNPTCMlhOLPxuQmdZy8LU2azZ+vbc=";
   };
 
   build-system = [
