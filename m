From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] home-assistant-custom-components.miraie: 1.1.7 -> 1.1.8
Date: Wed, 05 Aug 2026 17:38:28 +0000
Message-ID: <549606.patch.e2d53eb9cf40@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/e2d53eb9cf40d93f48bf188ef1a56f2eedf4283b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rkzofficial/ha-miraie-ac/compare/v1.1.7...v1.1.8

Changelog: https://github.com/rkzofficial/ha-miraie-ac/releases/tag/v1.1.8
---
 .../home-assistant/custom-components/miraie/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/miraie/package.nix b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
index 329c83391ddb..f9368325d10f 100644
--- a/pkgs/servers/home-assistant/custom-components/miraie/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "rkzofficial";
   domain = "miraie";
-  version = "1.1.7";
+  version = "1.1.8";
 
   src = fetchFromGitHub {
     owner = "rkzofficial";
     repo = "ha-miraie-ac";
     tag = "v${version}";
-    hash = "sha256-MYSxBtNvJQmnrtFszL41OFcvv2LKPTpTkbvUKLiqpzs=";
+    hash = "sha256-yBVPxhRPjbzcdXsks3pTLbjb0rJ4fuItrN8c7xNbErM=";
   };
 
   dependencies = [
