From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/93] home-assistant-custom-components.solax_modbus: 2026.08.2 -> 2026.09.1
Date: Wed, 02 Sep 2026 20:40:37 +0000
Message-ID: <559280.patch.6840f8b66e2d@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/6840f8b66e2dbdf228289f43603ecfffdea461eb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wills106/homeassistant-solax-modbus/compare/2026.08.2...2026.09.1

Changelog: https://github.com/wills106/homeassistant-solax-modbus/releases/tag/2026.09.1
---
 .../home-assistant/custom-components/solax_modbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
index 72a60345aca2..0dc03ee1e4e1 100644
--- a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "wills106";
   domain = "solax_modbus";
-  version = "2026.08.2";
+  version = "2026.09.1";
 
   src = fetchFromGitHub {
     owner = "wills106";
     repo = "homeassistant-solax-modbus";
     tag = version;
-    hash = "sha256-lcRLCFDpb6+uJDSxVNvsvzs19fbhqdknqCkJrmw9nrQ=";
+    hash = "sha256-OPZM8IJ1QjwHRey/IUs5Ar1tV9Xo4TMtAO6HaUReQNM=";
   };
 
   ignoreVersionRequirement = [
