From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] home-assistant-custom-components.planta: 1.3.1 -> 1.4.0
Date: Fri, 23 Oct 2026 20:24:33 +0000
Message-ID: <578029.patch.31f4afdd1c05@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/31f4afdd1c05e5d840ce1b771697669b5b88e76c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/natekspencer/ha-planta/compare/1.3.1...1.4.0

Changelog: https://github.com/natekspencer/ha-planta/releases/tag/1.4.0
---
 .../home-assistant/custom-components/planta/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/planta/package.nix b/pkgs/servers/home-assistant/custom-components/planta/package.nix
index af54edc2b9ba..80a9286be0e9 100644
--- a/pkgs/servers/home-assistant/custom-components/planta/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/planta/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "natekspencer";
   domain = "planta";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-planta";
     tag = finalAttrs.version;
-    hash = "sha256-LqRBWeman+ZwkIwfSWGuAW2aCwgmLXIME0U6uz+IDVE=";
+    hash = "sha256-nixvelT184Szo98JhLPFySghlCfurHq6MI9EW0j/S9w=";
   };
 
   postPatch = ''
