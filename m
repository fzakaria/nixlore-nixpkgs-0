From: "ArisoN" <arison@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire-control-center: 0.5.0 -> 0.5.1
Date: Sun, 16 Aug 2026 23:18:17 +0000
Message-ID: <553469.patch.c5c1a0bbd313@nixpkgs.nixlore.dev>
In-Reply-To: <553469@nixpkgs.nixlore.dev>
References: <553469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553469/commits/c5c1a0bbd313b1920053141ddf0c422507105ad3
X-GitHub-Login: ArisoN-ext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/knightinfected/PipeWireController/compare/v0.5.0...v0.5.1

Changelog: https://github.com/knightinfected/PipeWireController/blob/refs/tags/v0.5.1/CHANGELOG.md
---
 pkgs/by-name/pi/pipewire-control-center/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipewire-control-center/package.nix b/pkgs/by-name/pi/pipewire-control-center/package.nix
index cc1ba1fe91ce..48309c5a4bcf 100644
--- a/pkgs/by-name/pi/pipewire-control-center/package.nix
+++ b/pkgs/by-name/pi/pipewire-control-center/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pipewire-control-center";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "knightinfected";
     repo = "PipeWireController";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-18Tbwv4uv75U+l7TQY+6spppB5OkSfHmDn2pSy5EUGM=";
+    hash = "sha256-9XODnl2FDQAVZ3mtiP24wgzK5K2qYO9eW1hFr3y5Ra0=";
   };
 
   build-system = [
