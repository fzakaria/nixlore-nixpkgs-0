From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.moonraker: 1.12.1 -> 1.12.2
Date: Tue, 06 Jan 2026 19:45:05 +0000
Message-ID: <477531.patch.43044f6d1c7b@nixpkgs.nixlore.dev>
In-Reply-To: <477531@nixpkgs.nixlore.dev>
References: <477531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477531/commits/43044f6d1c7b7adc8e1faa0682ea35524ca7259d
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/marcolivierarsenault/moonraker-home-assistant/releases/tag/1.12.2
---
 .../home-assistant/custom-components/moonraker/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
index 592a4a59bd11..660d04cfff4f 100644
--- a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent rec {
   owner = "marcolivierarsenault";
   domain = "moonraker";
-  version = "1.12.1";
+  version = "1.12.2";
 
   src = fetchFromGitHub {
     owner = "marcolivierarsenault";
     repo = "moonraker-home-assistant";
     tag = version;
-    hash = "sha256-jTL6hdS3jcIWivo+3qnIq3tTdLQ7AhxHERdZ41CGbR8=";
+    hash = "sha256-EkdkP3NLcw0Zv5qdVrScu8ks3QRoDeVYCCMT6XP2j2I=";
   };
 
   dependencies = [
