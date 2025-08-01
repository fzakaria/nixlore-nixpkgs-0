From: "mivorasu" <mivorasu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] waydroid-helper: 0.1.2 -> 0.2.3
Date: Fri, 01 Aug 2025 20:21:54 +0000
Message-ID: <430209.patch.8393a7fbb268@nixpkgs.nixlore.dev>
In-Reply-To: <430209@nixpkgs.nixlore.dev>
References: <430209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430209/commits/8393a7fbb2682bbd9ea5510529eee15e323ef737
X-GitHub-Login: fm7-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ayasa520/waydroid-helper/compare/refs/tags/v0.1.2...refs/tags/v0.2.3

Changelog: https://github.com/ayasa520/waydroid-helper/releases/tag/v0.2.3
---
 pkgs/by-name/wa/waydroid-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index a57bf766b492..f84ce8caf412 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -26,14 +26,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "waydroid-helper";
-  version = "0.1.2";
+  version = "0.2.3";
   pyproject = false; # uses meson
 
   src = fetchFromGitHub {
     owner = "ayasa520";
     repo = "waydroid-helper";
     tag = "v${version}";
-    hash = "sha256-dYduO5Wi8Ia/pR1xQKPhC6Ek/1Q9fm2RaVuhm9KYiU0=";
+    hash = "sha256-QxtCxujf7S3YRx/4rRMecFBomP+9tqrIBdYhc3WQT20=";
   };
 
   postPatch = ''
@@ -104,7 +104,7 @@ python3Packages.buildPythonApplication rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Provides a user-friendly way to configure Waydroid and install extensions";
+    description = "User-friendly way to configure Waydroid and install extensions, including Magisk and ARM translation";
     homepage = "https://github.com/ayasa520/waydroid-helper";
     changelog = "https://github.com/ayasa520/waydroid-helper/releases/tag/${src.tag}";
     mainProgram = "waydroid-helper";
