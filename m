From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/57] home-assistant-custom-components.rct_power: 0.14.1 -> 0.14.2
Date: Wed, 07 Jan 2026 18:10:41 +0000
Message-ID: <477824.patch.70538a857f53@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/70538a857f537b2634a832197c61fd96f54facd1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/weltenwort/home-assistant-rct-power-integration/releases/tag/v0.14.2
---
 .../home-assistant/custom-components/rct_power/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/rct_power/package.nix b/pkgs/servers/home-assistant/custom-components/rct_power/package.nix
index 5e90be09b62c..e0045966172e 100644
--- a/pkgs/servers/home-assistant/custom-components/rct_power/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/rct_power/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "weltenwort";
   domain = "rct_power";
-  version = "0.14.1";
+  version = "0.14.2";
 
   src = fetchFromGitHub {
     owner = "weltenwort";
     repo = "home-assistant-rct-power-integration";
     tag = "v${version}";
-    hash = "sha256-wM66MyRhBsMfUr+KlqV4jSuXcnKfW0fkbDAyuU2crsc=";
+    hash = "sha256-AsDMHPKCpbne2ZcRelcIgxm1i/RZcFU8fLOvkwEodOE=";
   };
 
   dependencies = [
