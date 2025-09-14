From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.climate_group: 1.0.7 -> 1.0.8
Date: Sun, 14 Sep 2025 08:06:19 +0000
Message-ID: <442842.patch.683d26f35126@nixpkgs.nixlore.dev>
In-Reply-To: <442842@nixpkgs.nixlore.dev>
References: <442842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442842/commits/683d26f3512693313d912908408abf16f7256f2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/climate_group/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/climate_group/package.nix b/pkgs/servers/home-assistant/custom-components/climate_group/package.nix
index c80c8aa79b00..1a8085aeb736 100644
--- a/pkgs/servers/home-assistant/custom-components/climate_group/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/climate_group/package.nix
@@ -6,13 +6,13 @@
 buildHomeAssistantComponent rec {
   owner = "bjrnptrsn";
   domain = "climate_group";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "climate_group";
     tag = version;
-    hash = "sha256-f/VQUNzRSxmKGNgijaafQ5NbngUUKmcdkafYC3Ol9qM=";
+    hash = "sha256-HwMHhrmQ+fbdLHQAM+ka/1oNCIBFaLTqOlPMzCEEeQ0=";
   };
 
   meta = {
