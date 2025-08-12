From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.homematicip_local: 1.85.1 -> 1.85.2b1
Date: Tue, 12 Aug 2025 22:33:40 +0000
Message-ID: <433223.patch.fec98e367f2a@nixpkgs.nixlore.dev>
In-Reply-To: <433223@nixpkgs.nixlore.dev>
References: <433223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433223/commits/fec98e367f2aaca832b48df06348fdb25d5015f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/custom_homematic/compare/refs/tags/1.85.1...refs/tags/1.85.2b1

Changelog: https://github.com/SukramJ/custom_homematic/blob/1.85.2b1/changelog.md
---
 .../custom-components/homematicip_local/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index 13f73cd12951..efeaac6c45b2 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "SukramJ";
   domain = "homematicip_local";
-  version = "1.85.1";
+  version = "1.85.2b1";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "custom_homematic";
     tag = version;
-    hash = "sha256-6dZKr65uGW67pExyhIYDu+3U7QmCVU9CaeUcBl2XPm4=";
+    hash = "sha256-cW4ixKCOc2E7/W1bm4MX16ef/tvkq4wY9hZuF5z+C3Y=";
   };
 
   postPatch = ''
