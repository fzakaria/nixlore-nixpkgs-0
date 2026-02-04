From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.pirate-weather: 1.8.3 -> 1.8.4b1
Date: Wed, 04 Feb 2026 13:13:58 +0000
Message-ID: <486917.patch.a83e7bf1dbd6@nixpkgs.nixlore.dev>
In-Reply-To: <486917@nixpkgs.nixlore.dev>
References: <486917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486917/commits/a83e7bf1dbd6b62b97123a8e5ba832cea081326c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/pirate-weather/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
index 05515a10dd4c..53ba41a22dcc 100644
--- a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "Pirate-Weather";
   domain = "pirateweather";
-  version = "1.8.3";
+  version = "1.8.4b1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "pirate-weather-ha";
     tag = "v${version}";
-    hash = "sha256-0IEuMuzTj6puUXYr815ZOn5pqu11R+uhKKsSVtxMvHM=";
+    hash = "sha256-fJbUoyOAFZy1JdeOh4LhOBCPZs11RHiA3/EDQ7SGGSA=";
   };
 
   nativeCheckInputs = [
