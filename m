From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.versatile_thermostat: 10.5.1 -> 10.6.5
Date: Fri, 13 Nov 2026 17:44:33 +0000
Message-ID: <587776.patch.824a8f0279eb@nixpkgs.nixlore.dev>
In-Reply-To: <587776@nixpkgs.nixlore.dev>
References: <587776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587776/commits/824a8f0279eb98f80debe5c46ae31e7a5a7aa6c2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmcollin78/versatile_thermostat/compare/10.5.1...10.6.5

Changelog: https://github.com/jmcollin78/versatile_thermostat/releases/tag/10.6.5
---
 .../custom-components/versatile_thermostat/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/versatile_thermostat/package.nix b/pkgs/servers/home-assistant/custom-components/versatile_thermostat/package.nix
index 56303722f51f..d603bce1b8a5 100644
--- a/pkgs/servers/home-assistant/custom-components/versatile_thermostat/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/versatile_thermostat/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "jmcollin78";
   domain = "versatile_thermostat";
-  version = "10.5.1";
+  version = "10.6.5";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     tag = version;
-    hash = "sha256-uwKEFyMEN4jTCe1pr4TqpBFKY8eUMoPbO38DXMMjOyQ=";
+    hash = "sha256-LN9wVuAYtI6rf3wdGLLQCwIjR1Orli9+UBj6bity7p8=";
   };
 
   dependencies = [
