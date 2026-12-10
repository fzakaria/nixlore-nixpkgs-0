From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.battery-state-card: 4.3.0 -> 4.4.0
Date: Thu, 10 Dec 2026 17:23:21 +0000
Message-ID: <600430.patch.6be3d56f04e8@nixpkgs.nixlore.dev>
In-Reply-To: <600430@nixpkgs.nixlore.dev>
References: <600430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600430/commits/6be3d56f04e8726f3f2170b6601b71a90e474d9a
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/maxwroc/battery-state-card/compare/v4.3.0...v4.4.0

Changelog: https://github.com/maxwroc/battery-state-card/releases/tag/v4.4.0
---
 .../custom-lovelace-modules/battery-state-card/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
index 4517c5ac7b55..03cc47a9123c 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "battery-state-card";
-  version = "4.3.0";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "maxwroc";
     repo = "battery-state-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qjpPdF3+dwVHr2u9UyU51WlJtok5Ogo8sjRr7wm4P4w=";
+    hash = "sha256-KxGrPM3gEBAZ998exM0FU8/P/UDGwsglFqtemu1/iRQ=";
   };
 
-  npmDepsHash = "sha256-BiTi81obyKV6PR9y+ZD0+jAepi24zTYXbBlbNXUUTwk=";
+  npmDepsHash = "sha256-kPY1kPI3NjfqLiaLjZo+YdDRJ4APkZEE4c2APMj57Wo=";
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
