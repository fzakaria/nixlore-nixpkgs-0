From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/37] home-assistant-custom-components.meshcore: 3.0.1 -> 3.0.3
Date: Fri, 16 Oct 2026 21:02:05 +0000
Message-ID: <574983.patch.3405d24c17ae@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/3405d24c17ae74f07d45736bf43c78567a32179a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meshcore-dev/meshcore-ha/compare/v3.0.1...v3.0.3

Changelog: https://github.com/meshcore-dev/meshcore-ha/releases/tag/v3.0.3
---
 .../home-assistant/custom-components/meshcore/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
index 5611fc752c20..311d3ae8eba7 100644
--- a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
@@ -15,13 +15,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "meshcore-dev";
   domain = "meshcore";
-  version = "3.0.1";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "meshcore-dev";
     repo = "meshcore-ha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-psPwZcMypAXf5vMvJZcSwPRxxbHkqEW3BwbTrw7u2qc=";
+    hash = "sha256-G1mrYz40Z4Lrk5OBhk2i3knYA+tjfDFXYQibn2E5Y+A=";
   };
 
   dependencies = [
