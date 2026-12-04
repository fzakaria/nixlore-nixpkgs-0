From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.versatile_thermostat: 10.6.5 -> 11.0.1
Date: Fri, 04 Dec 2026 05:51:41 +0000
Message-ID: <597356.patch.2f1d1e533e0c@nixpkgs.nixlore.dev>
In-Reply-To: <597356@nixpkgs.nixlore.dev>
References: <597356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597356/commits/2f1d1e533e0c356e0d841e3a164ad7f0abf5dcee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/versatile_thermostat/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/versatile_thermostat/package.nix b/pkgs/servers/home-assistant/custom-components/versatile_thermostat/package.nix
index d603bce1b8a5..9fc647959ee8 100644
--- a/pkgs/servers/home-assistant/custom-components/versatile_thermostat/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/versatile_thermostat/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "jmcollin78";
   domain = "versatile_thermostat";
-  version = "10.6.5";
+  version = "11.0.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     tag = version;
-    hash = "sha256-LN9wVuAYtI6rf3wdGLLQCwIjR1Orli9+UBj6bity7p8=";
+    hash = "sha256-8D2Y5CsgnvvHMQ/xttdPVH7w0DbaWpPfFjOr3U5pMFY=";
   };
 
   dependencies = [
