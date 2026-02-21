From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.luxer_one: 0.2.0 -> 0.3.0
Date: Sat, 21 Feb 2026 23:58:16 +0000
Message-ID: <492890.patch.f8e8b3a81ad4@nixpkgs.nixlore.dev>
In-Reply-To: <492890@nixpkgs.nixlore.dev>
References: <492890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492890/commits/f8e8b3a81ad4b63fd795bb055386f41a29e1ddf1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tjhorner/home-assistant-luxer-one/compare/v0.2.0...v0.3.0

Changelog: https://github.com/tjhorner/home-assistant-luxer-one/releases/tag/v0.3.0
---
 .../home-assistant/custom-components/luxer_one/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix b/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
index c339419bda25..aca36ef8e109 100644
--- a/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "tjhorner";
   domain = "luxer";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "tjhorner";
     repo = "home-assistant-luxer-one";
     tag = "v${version}";
-    hash = "sha256-D92PhI23iGbSqvc1Myi9+KHYXpeArivXwFS5bGLn8Tk=";
+    hash = "sha256-bzAdroFE25L0gy1FURYF5p8BaTjzHKtmpKWweDAQH0s=";
   };
 
   meta = {
