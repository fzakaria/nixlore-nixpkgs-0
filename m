From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "home-assistant-custom-components.homematicip_local: 2.13.0 -> 2.13.1b1"
Date: Mon, 07 Dec 2026 23:25:56 +0000
Message-ID: <599000.patch.ead5caab1465@nixpkgs.nixlore.dev>
In-Reply-To: <599000@nixpkgs.nixlore.dev>
References: <599000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599000/commits/ead5caab1465649b59943bb49af0c7916262c803
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4b8399ab11d303c0324f7cacc4fd26d412712ba5.
---
 .../custom-components/homematicip_local/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index 1961b5028885..0928257138e0 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -17,13 +17,13 @@
 buildHomeAssistantComponent rec {
   owner = "SukramJ";
   domain = "homematicip_local";
-  version = "2.13.1b1";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "custom_homematic";
     tag = version;
-    hash = "sha256-1mkieDEqwuCk1ca2HoJI8RK6nBCM4/FwJemMy+Kgty4=";
+    hash = "sha256-hjPuNV/LkNj+8uthBLPkR+q/l4ubKHhInX73sM94CZo=";
   };
 
   postPatch = ''
