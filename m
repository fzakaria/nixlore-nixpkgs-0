From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zwave-js-server: 3.11.0 -> 3.12.0
Date: Fri, 04 Dec 2026 17:17:55 +0000
Message-ID: <597570.patch.d243eb080f3a@nixpkgs.nixlore.dev>
In-Reply-To: <597570@nixpkgs.nixlore.dev>
References: <597570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597570/commits/d243eb080f3a205c0554f861ac4e95da708fe3d0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbfa2c8a8781a0b64d3cb1146fc3d02a2ddb3efe)
---
 pkgs/by-name/zw/zwave-js-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zw/zwave-js-server/package.nix b/pkgs/by-name/zw/zwave-js-server/package.nix
index 555fffcf98c5..fe5528414bec 100644
--- a/pkgs/by-name/zw/zwave-js-server/package.nix
+++ b/pkgs/by-name/zw/zwave-js-server/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "zwave-js-server";
-  version = "3.11.0";
+  version = "3.12.0";
 
   src = fetchFromGitHub {
     owner = "zwave-js";
     repo = "zwave-js-server";
     rev = version;
-    hash = "sha256-BX6q7rcw4ib+JUWj4Nuh2OF9E1xwbaa7GFleaQ6NSqI=";
+    hash = "sha256-jhHeQfWtDPEnSdA9/s6p04f++3JHMeC/AWsGNgWpv9o=";
   };
 
-  npmDepsHash = "sha256-aauTtyRgz2XJYMMMvW2tSPeZPSVRjOJG3xBR7MuSLME=";
+  npmDepsHash = "sha256-BirJSLT6HbdD78RmS1Vyq+g4j0x4K8nKEdWeGDz+L3k=";
 
   # For some reason the zwave-js dependency is in devDependencies
   npmFlags = [ "--include=dev" ];
