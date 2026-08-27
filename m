From: "ArisoN" <arison@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire-control-center: 0.5.1 -> 0.6.0
Date: Thu, 27 Aug 2026 00:49:43 +0000
Message-ID: <556874.patch.9d1ea261c901@nixpkgs.nixlore.dev>
In-Reply-To: <556874@nixpkgs.nixlore.dev>
References: <556874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556874/commits/9d1ea261c901c5d37457dc1a7a03ba3605868adc
X-GitHub-Login: ArisoN-ext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/knightinfected/PipeWireController/compare/v0.5.1...v0.6.0

Changelog: https://github.com/knightinfected/PipeWireController/blob/refs/tags/v0.6.0/CHANGELOG.md
---
 pkgs/by-name/pi/pipewire-control-center/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipewire-control-center/package.nix b/pkgs/by-name/pi/pipewire-control-center/package.nix
index 48309c5a4bcf..ff013589219a 100644
--- a/pkgs/by-name/pi/pipewire-control-center/package.nix
+++ b/pkgs/by-name/pi/pipewire-control-center/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pipewire-control-center";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "knightinfected";
     repo = "PipeWireController";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9XODnl2FDQAVZ3mtiP24wgzK5K2qYO9eW1hFr3y5Ra0=";
+    hash = "sha256-yoM4tr3yJEt2QlTmYAWiTm28SEZ5LWk5JrA6YVQ+d8k=";
   };
 
   build-system = [
