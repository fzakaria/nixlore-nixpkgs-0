From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/32] home-assistant-custom-components.fellow: 2.0.0 -> 2.0.1
Date: Sun, 06 Sep 2026 01:28:53 +0000
Message-ID: <560380.patch.5249a546a1c5@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/5249a546a1c50d4f70b83ad5eab3c85c2dad861e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kristofferR/FellowAiden-HomeAssistant/compare/v2.0.0...v2.0.1

Changelog: https://github.com/kristofferR/FellowAiden-HomeAssistant/releases/tag/v2.0.1
---
 .../home-assistant/custom-components/fellow/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/fellow/package.nix b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
index fdac05ce86b2..65c8ff22d692 100644
--- a/pkgs/servers/home-assistant/custom-components/fellow/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "kristofferR";
   domain = "fellow";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "kristofferR";
     repo = "FellowAiden-HomeAssistant";
     tag = "v${version}";
-    hash = "sha256-M3wSjIBlCGj5p7dz3O2l76TxNcNFFpsB7t30MZvJSvE=";
+    hash = "sha256-DiVEHIPyMzbifydNarOAo4aMoMxoOW5AWRx7tvviPQA=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
