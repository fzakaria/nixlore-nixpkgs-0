From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.ha_mcp_tools: add voluptuous-openapi
Date: Fri, 11 Sep 2026 04:13:03 +0000
Message-ID: <562129.patch.94eb12e802b9@nixpkgs.nixlore.dev>
In-Reply-To: <562129@nixpkgs.nixlore.dev>
References: <562129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562129/commits/94eb12e802b91e63363cb41bf66d1a5ce04c6b15
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/ha_mcp_tools/package.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
index 3a1a5407bf68..3fe84cf417c0 100644
--- a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
@@ -3,6 +3,7 @@
   ha-mcp,
   nix-update-script,
   ruamel-yaml,
+  voluptuous-openapi,
 }:
 
 buildHomeAssistantComponent {
@@ -13,6 +14,7 @@ buildHomeAssistantComponent {
   dependencies = [
     ha-mcp
     ruamel-yaml
+    voluptuous-openapi
   ];
 
   passthru.updateScript = nix-update-script {
