From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] home-assistant-custom-components.alphaess: 0.8.4 -> 0.8.5
Date: Fri, 19 Jun 2026 21:43:27 +0000
Message-ID: <533440.patch.5473c754df5b@nixpkgs.nixlore.dev>
In-Reply-To: <533440@nixpkgs.nixlore.dev>
References: <533440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533440/commits/5473c754df5be9eebff6e29e5e9a9b9b17e107ad
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CharlesGillanders/homeassistant-alphaESS/compare/v0.8.4...v0.8.5
---
 .../home-assistant/custom-components/alphaess/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/alphaess/package.nix b/pkgs/servers/home-assistant/custom-components/alphaess/package.nix
index 2e3c0012d56f..9ff7d45c605f 100644
--- a/pkgs/servers/home-assistant/custom-components/alphaess/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/alphaess/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "CharlesGillanders";
   domain = "alphaess";
-  version = "0.8.4";
+  version = "0.8.5";
 
   src = fetchFromGitHub {
     owner = "CharlesGillanders";
     repo = "homeassistant-alphaESS";
     tag = "v${version}";
-    hash = "sha256-p5F1qBeTQ/LshyvApo0xWN/WmFLFf7J9tL7XiIr+/fU=";
+    hash = "sha256-7IswE+Eqdo+hXic4MQ+vx6lBAudoQPW80eT6AEPFDjQ=";
   };
 
   dependencies = [
