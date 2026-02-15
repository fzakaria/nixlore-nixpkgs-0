From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.luxer_one: 0-unstable-2023-03-27 -> 0.2.0
Date: Sun, 15 Feb 2026 12:01:22 +0000
Message-ID: <490643.patch.672ecdc3f471@nixpkgs.nixlore.dev>
In-Reply-To: <490643@nixpkgs.nixlore.dev>
References: <490643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490643/commits/672ecdc3f471e0d794a7695206e035ddd43cecce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tjhorner/home-assistant-luxer-one/releases/tag/v0.2.0
---
 .../custom-components/luxer_one/package.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix b/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
index f36f2283c505..c339419bda25 100644
--- a/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
@@ -2,22 +2,22 @@
   lib,
   fetchFromGitHub,
   buildHomeAssistantComponent,
-  ruff,
 }:
 
-buildHomeAssistantComponent {
+buildHomeAssistantComponent rec {
   owner = "tjhorner";
   domain = "luxer";
-  version = "0-unstable-2023-03-27";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "tjhorner";
     repo = "home-assistant-luxer-one";
-    rev = "f6a810034ab76e6a8635de755c4a1750e86b1674";
-    hash = "sha256-WmsL0NLe2ICqNGbEQ4vg1EzcZgIGi++G9aDyKjnmJMs=";
+    tag = "v${version}";
+    hash = "sha256-D92PhI23iGbSqvc1Myi9+KHYXpeArivXwFS5bGLn8Tk=";
   };
 
   meta = {
+    changelog = "https://github.com/tjhorner/home-assistant-luxer-one/releases/tag/${src.tag}";
     description = "Home Assistant integration for Luxer One";
     homepage = "https://github.com/tjhorner/home-assistant-luxer-one";
     license = lib.licenses.mit;
