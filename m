From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] home-assistant-custom-components.ntfy: 1.2.0 -> 1.2.0-pre.4
Date: Wed, 07 Oct 2026 16:30:43 +0000
Message-ID: <571402.patch.f9cd7eb8b46f@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/f9cd7eb8b46f57bc5b0b0680d0110f2f9c5e29ad
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hbrennhaeuser/homeassistant_integration_ntfy/compare/v1.2.0...v1.2.0-pre.4
---
 .../servers/home-assistant/custom-components/ntfy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
index e839fe073bc4..e448ba8568f7 100644
--- a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "hbrennhaeuser";
   domain = "ntfy";
-  version = "1.2.0";
+  version = "1.2.0-pre.4";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant_integration_ntfy";
     rev = "v${version}";
-    hash = "sha256-cy4aHrUdFlMGQt9we0pA8TEGffQEGptZoaSKxwXD4kM=";
+    hash = "sha256-iDQE/pyXMSvOt9+CgXUb+1XoMHUjPhIByspsKLU0Z50=";
   };
 
   dependencies = [
