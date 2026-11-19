From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.battery-state-card: 4.2.0 -> 4.3.0
Date: Thu, 19 Nov 2026 22:32:04 +0000
Message-ID: <590638.patch.3b2ae3342e1c@nixpkgs.nixlore.dev>
In-Reply-To: <590638@nixpkgs.nixlore.dev>
References: <590638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590638/commits/3b2ae3342e1ca540d35e7d96dabf32098f79efdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/battery-state-card/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
index 0fa8f04bbbf3..4517c5ac7b55 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "battery-state-card";
-  version = "4.2.0";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "maxwroc";
     repo = "battery-state-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IP1l9/WJphXQlLDVSYK59WEiG5/+D30WUqVP3uybeIE=";
+    hash = "sha256-qjpPdF3+dwVHr2u9UyU51WlJtok5Ogo8sjRr7wm4P4w=";
   };
 
-  npmDepsHash = "sha256-Hsldl3tATfEPw5GsrhdnLXj3Smy2cAmBA2NIeY1sNK0=";
+  npmDepsHash = "sha256-BiTi81obyKV6PR9y+ZD0+jAepi24zTYXbBlbNXUUTwk=";
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
