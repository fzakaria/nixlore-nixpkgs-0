From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] home-assistant-custom-components.solax_modbus: 2026.06.5 -> 2026.06.6
Date: Fri, 19 Jun 2026 21:43:36 +0000
Message-ID: <533440.patch.8959419b5a37@nixpkgs.nixlore.dev>
In-Reply-To: <533440@nixpkgs.nixlore.dev>
References: <533440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533440/commits/8959419b5a37c7ba5c82c2dcd03de639b5c363ff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wills106/homeassistant-solax-modbus/compare/2026.06.5...2026.06.6

Changelog: https://github.com/wills106/homeassistant-solax-modbus/releases/tag/2026.06.6
---
 .../home-assistant/custom-components/solax_modbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
index 79cba9d5d0f4..ea455dff2e5f 100644
--- a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "wills106";
   domain = "solax_modbus";
-  version = "2026.06.5";
+  version = "2026.06.6";
 
   src = fetchFromGitHub {
     owner = "wills106";
     repo = "homeassistant-solax-modbus";
     tag = version;
-    hash = "sha256-FNb/3SwpJb5fPJ/qegLy6XMxHs3YQjHAjkgmL+14qMI=";
+    hash = "sha256-25JXvgcxx2DX7/obQhdlpCtMKxrZnEmpqChn/gaiRhk=";
   };
 
   dependencies = [ pymodbus ];
