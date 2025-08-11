From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.homematicip_local: 1.85.1b2 -> 1.85.1
Date: Mon, 11 Aug 2025 03:16:37 +0000
Message-ID: <432686.patch.e09c7b098b53@nixpkgs.nixlore.dev>
In-Reply-To: <432686@nixpkgs.nixlore.dev>
References: <432686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432686/commits/e09c7b098b534ac3c46ef9b4035101982050f4cb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/custom_homematic/compare/refs/tags/1.85.1b2...refs/tags/1.85.1

Changelog: https://github.com/SukramJ/custom_homematic/blob/1.85.1/changelog.md
---
 .../custom-components/homematicip_local/package.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index 056824f5e659..13f73cd12951 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -9,7 +9,7 @@
 buildHomeAssistantComponent rec {
   owner = "SukramJ";
   domain = "homematicip_local";
-  version = "1.85.1b2";
+  version = "1.85.1";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
