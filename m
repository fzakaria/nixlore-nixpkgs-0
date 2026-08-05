From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] home-assistant-custom-components.octopus_energy: 18.3.3 -> 19.0.0
Date: Wed, 05 Aug 2026 17:38:29 +0000
Message-ID: <549606.patch.4e1013316045@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/4e10133160458a258bd2f36098cc977f473811ea
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BottlecapDave/HomeAssistant-OctopusEnergy/compare/v18.3.3...v19.0.0

Changelog: https://github.com/BottlecapDave/HomeAssistant-OctopusEnergy/releases/tag/v19.0.0
---
 .../custom-components/octopus_energy/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
index c42279e173ac..6b7b5c09f5c9 100644
--- a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "BottlecapDave";
   domain = "octopus_energy";
-  version = "18.3.3";
+  version = "19.0.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "HomeAssistant-OctopusEnergy";
     tag = "v${version}";
-    hash = "sha256-HETG4kp76j8nKpacuQtVMeSvu70VVe1XfZXu+bGi1eU=";
+    hash = "sha256-TokaYlK1hLYANsxV/XXhm+CEYQZIcPanTakYyE2zSOs=";
   };
 
   dependencies = [ pydantic ];
