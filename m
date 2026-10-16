From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/37] home-assistant-custom-components.solax_modbus: 2026.09.4 -> 2026.10.01
Date: Fri, 16 Oct 2026 21:02:12 +0000
Message-ID: <574983.patch.ee5ef5b130a0@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/ee5ef5b130a076c7a98513ead09bb8f4c98be69f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wills106/homeassistant-solax-modbus/compare/2026.09.4...2026.10.01

Changelog: https://github.com/wills106/homeassistant-solax-modbus/releases/tag/2026.10.01
---
 .../home-assistant/custom-components/solax_modbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
index ee3e5f563f52..4fc76921c42e 100644
--- a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "wills106";
   domain = "solax_modbus";
-  version = "2026.09.4";
+  version = "2026.10.01";
 
   src = fetchFromGitHub {
     owner = "wills106";
     repo = "homeassistant-solax-modbus";
     tag = version;
-    hash = "sha256-7Q1U49yCYOVGJ5QBBeB6KptL3242KzxPvkpcNkeXElg=";
+    hash = "sha256-DezbFCR4xZviZGaaQfEZ3p/f41dbOkLsdSRo/OiZzKk=";
   };
 
   ignoreVersionRequirement = [
