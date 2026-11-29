From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] home-assistant-custom-components.homematicip_local: 2.12.3 -> 2.13.0
Date: Sun, 29 Nov 2026 22:44:45 +0000
Message-ID: <595263.patch.7b90b985cfeb@nixpkgs.nixlore.dev>
In-Reply-To: <595263@nixpkgs.nixlore.dev>
References: <595263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595263/commits/7b90b985cfebafa85ed7ce7dd1e8c550fb814324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/custom_homematic/compare/2.12.3...2.13.0

Changelog: https://github.com/SukramJ/custom_homematic/blob/2.13.0/changelog.md
---
 .../custom-components/homematicip_local/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index d95cb37d59e0..0928257138e0 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -17,13 +17,13 @@
 buildHomeAssistantComponent rec {
   owner = "SukramJ";
   domain = "homematicip_local";
-  version = "2.12.3";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "custom_homematic";
     tag = version;
-    hash = "sha256-/6jZH9LJSayaUg3wy+AiBnYQ2SikLDdMu+FEUc1ixtk=";
+    hash = "sha256-hjPuNV/LkNj+8uthBLPkR+q/l4ubKHhInX73sM94CZo=";
   };
 
   postPatch = ''
