From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.volkswagencarnet: 5.0.4 -> 5.1.2
Date: Mon, 24 Nov 2025 21:01:04 +0000
Message-ID: <464699.patch.ffe07c84de5f@nixpkgs.nixlore.dev>
In-Reply-To: <464699@nixpkgs.nixlore.dev>
References: <464699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464699/commits/ffe07c84de5f8ca5f40477014c2c516ba7bc9792
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robinostlund/homeassistant-volkswagencarnet/compare/v5.0.4...v5.1.2

Changelog: https://github.com/robinostlund/homeassistant-volkswagencarnet/releases/tag/v5.1.0
           https://github.com/robinostlund/homeassistant-volkswagencarnet/releases/tag/v5.1.1
           https://github.com/robinostlund/homeassistant-volkswagencarnet/releases/tag/v5.1.2
---
 .../custom-components/volkswagencarnet/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
index a0ce02cf33dd..127cd2076165 100644
--- a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "robinostlund";
   domain = "volkswagencarnet";
-  version = "5.0.4";
+  version = "5.1.2";
 
   src = fetchFromGitHub {
     owner = "robinostlund";
     repo = "homeassistant-volkswagencarnet";
     tag = "v${version}";
-    hash = "sha256-DhvbPIL/2l0GJIKdHnAGf+ldPslnVeT30FjIYsyeCoA=";
+    hash = "sha256-V9/g+MzW5Bva/sxR44Fq1Rf5IZstpfKLUNZf2SqP/YM=";
   };
 
   dependencies = [ volkswagencarnet ];
