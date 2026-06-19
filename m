From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] home-assistant-custom-components.meshcore: 2.7.0 -> 2.8.0
Date: Fri, 19 Jun 2026 21:43:32 +0000
Message-ID: <533440.patch.6d53c84c2f06@nixpkgs.nixlore.dev>
In-Reply-To: <533440@nixpkgs.nixlore.dev>
References: <533440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533440/commits/6d53c84c2f068ff1596cb289f53603ae78d7c3ad
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meshcore-dev/meshcore-ha/compare/v2.7.0...v2.8.0

Changelog: https://github.com/meshcore-dev/meshcore-ha/releases/tag/v2.8.0
---
 .../home-assistant/custom-components/meshcore/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
index 3f87437585a0..72074dbc23a0 100644
--- a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "meshcore-dev";
   domain = "meshcore";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "meshcore-dev";
     repo = "meshcore-ha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DykWjoMVVKzDa05UtytrkwUej80zteZThi8E3e7M+ZU=";
+    hash = "sha256-K1DYBcuAilcKBzQVSUQvoA9OoxUbtfISYNY8IwgUdZk=";
   };
 
   dependencies = [
